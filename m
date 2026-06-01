From: "Eason20000" <Eason20000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeInitrdNG: malformed squashfs images when filesize exceeds 2GB
Date: Mon, 01 Jun 2026 18:21:01 +0000
Message-ID: <203593.c4595322430@nixpkgs.nixlore.dev>
In-Reply-To: <203593@nixpkgs.nixlore.dev>
References: <203593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203593#issuecomment-4595322430
X-GitHub-Login: Eason20000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be happening again when specifying boot.kernelPackages = pkgs.linuxPackages_6_6.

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

            boot.initrd.systemd.emergencyAccess = true;

            time.timeZone = "Asia/Shanghai";
            i18n.defaultLocale = "zh_CN.UTF-8";

            system.stateVersion = config.system.nixos.release;

            nixpkgs.config.allowUnfree = true;
            my.nixos = {
              hardware = {
                # This gets a 6.6 kernel and it's some how not booting
                # from a big initrd like if we enable xfce stuff.
                # https://github.com/NixOS/nixpkgs/issues/203593
                # https://github.com/NixOS/nixpkgs/pull/203750
                # TODO: fix this
                zhaoxin.enable = true;
                # it sets:
                #boot.kernelPackages = pkgs.linuxPackages_6_6;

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
      initrd = "${sys.config.system.build.netbootRamdisk}/initrd";
      cmdLine = "init=${sys.config.system.build.toplevel}/init loglevel=4";
    };

  };
}
```

Commenting out the Xfce desktop settings above and obtaining a file smaller than 2 GB allows the system to boot successfully.
