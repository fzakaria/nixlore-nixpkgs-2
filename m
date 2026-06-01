From: "Eason20000" <Eason20000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeInitrdNG: malformed squashfs images when filesize exceeds 2GB
Date: Mon, 01 Jun 2026 19:09:29 +0000
Message-ID: <203593.c4595660595@nixpkgs.nixlore.dev>
In-Reply-To: <203593@nixpkgs.nixlore.dev>
References: <203593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203593#issuecomment-4595660595
X-GitHub-Login: Eason20000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix is to download the rootfs inside the initrd:

``` nix
# server.nix — PXE netboot server for Minecraft club
# Builds a custom netboot image from netboot-base.nix, serves via pixiecore.
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let
  cfg = config.my.nixos.mcc-netboot.server;

  sys = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      (
        {
          config,
          pkgs,
          lib,
          modulesPath,
          ...
        }:
        {
          imports = [
            (modulesPath + "/installer/netboot/netboot-base.nix")
            ../../../pkgs
            ../hardware
          ];
          config = {
            netboot.squashfsCompression = "zstd -Xcompression-level 6";

            boot.initrd.availableKernelModules = [
              "r8169"
              "e1000e"
            ];

            boot.initrd.systemd.emergencyAccess = true;

            boot.initrd.systemd.network = {
              enable = true;
              networks."10-wired" = {
                matchConfig.Name = "en*";
                networkConfig = {
                  DHCP = "yes";
                };
              };
            };

            boot.initrd.systemd.storePaths = with pkgs; [ pkgs.aria2 ];
            boot.initrd.systemd.services.download-squashfs = {
              description = "Download Nix Store SquashFS";
              wantedBy = [ "initrd-fs.target" ];
              after = [ "network-online.target" ];
              requires = [ "network-online.target" ];
              before = [ "sysroot-nix-.ro\\x2dstore.mount" ];
              requiredBy = [ "sysroot-nix-.ro\\x2dstore.mount" ];
              unitConfig.DefaultDependencies = "no";
              serviceConfig = {
                Type = "oneshot";
                RemainAfterExit = true;
              };
              script = ''
                SQUASHFS_URL=""
                for o in $(cat /proc/cmdline); do
                  case "$o" in
                    squashfs_url=*)  SQUASHFS_URL="''${o#squashfs_url=}" ;;
                  esac
                done
                [ -n "$SQUASHFS_URL" ]  || { echo "FATAL: no squashfs_url=";  exit 1; }
                ${pkgs.aria2}/bin/aria2c \
                  --allow-overwrite=true \
                  --auto-file-renaming=false \
                  "$SQUASHFS_URL" \
                  --dir=/ \
                  --out=nix-store.squashfs
              '';
            };

            time.timeZone = "Asia/Shanghai";
            i18n.defaultLocale = "zh_CN.UTF-8";

            system.stateVersion = config.system.nixos.release;

            nixpkgs.config.allowUnfree = true;
            my.nixos = {
              hardware = {
                # This get you a 6.6 kernel and it's some how not booting
                # from a big initrd like if we enable xfce stuff.
                # https://github.com/NixOS/nixpkgs/issues/203593
                # https://github.com/NixOS/nixpkgs/pull/203750
                # TODO: fix/report this
                # Bypassed with initrd download
                zhaoxin.enable = true;
                zramSwap.enable = true;
              };
            };

            services.xserver = {
              enable = true;
              desktopManager = {
                xterm.enable = false;
                xfce = {
                  enable = true;
                  enableScreensaver = false;
                };
              };
            };
            services.displayManager = {
              defaultSession = "xfce";
              autoLogin.user = "nixos";
            };

            programs.firefox.enable = true;

            environment.systemPackages = with pkgs; [ hmcl ];

            fonts = {
              fontDir.enable = true;
              enableDefaultPackages = true;
              packages = with pkgs; [
                corefonts
                noto-fonts
                noto-fonts-cjk-sans
                noto-fonts-cjk-serif
                noto-fonts-color-emoji
              ];
              fontconfig = {
                defaultFonts = {
                  sansSerif = [
                    "Noto Sans"
                    "Noto Sans CJK SC"
                  ];
                  serif = [
                    "Noto Serif"
                    "Noto Serif CJK SC"
                  ];
                  monospace = [
                    "Noto Sans Mono"
                    "Noto Sans Mono CJK SC"
                  ];
                };
              };
            };

          };
        }
      )
    ];
  };

in
{
  options.my.nixos.mcc-netboot.server = {
    enable = lib.mkEnableOption "PXE netboot server for Minecraft club";
  };

  config = lib.mkIf cfg.enable {
    services.pixiecore = {
      enable = true;
      openFirewall = true;
      dhcpNoBind = true;
      kernel = "${sys.config.system.build.kernel}/${sys.pkgs.stdenv.hostPlatform.linux-kernel.target}";
      initrd = "${sys.config.system.build.initialRamdisk}/initrd";
      cmdLine = "init=${sys.config.system.build.toplevel}/init squashfs_url=http://$\${next-server}:8080/nix-store.squashfs loglevel=4";
    };

    systemd.tmpfiles.rules = [
      "L+ /var/lib/mcc-netboot/nix-store.squashfs - - - - ${sys.config.system.build.squashfsStore}"
    ];

    systemd.services.mcc-netboot-files = {
      description = "MCC Netboot SquashFS HTTP Server";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.darkhttpd}/bin/darkhttpd /var/lib/mcc-netboot --port 8080 --no-server-id";
        Restart = "always";
      };
    };
    networking.firewall.allowedTCPPorts = [ 8080 ];

  };
}
```
