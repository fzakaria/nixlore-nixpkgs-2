From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Sun, 07 Apr 2024 11:37:29 +0000
Message-ID: <163024.c2041439916@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-2041439916
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, the `.kopiaginore` file cannot be a symlink, so there's an issue with managing it declaratively as part of a `home-manager` config, for example. [kopia/kopia#2037](https://github.com/kopia/kopia/issues/2037)

While obviously the upstream solution would be preferred, on HM I'm using the following trick to get actual files (outside the nix store) in any location as the correct user:

```nix
  systemd.user.services.sops2homedots =
    lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
      Unit = {
        Description = "write dotfiles from sops secrets";
        Requires = "sops-nix.service";
        After = "sops-nix.service";
      };
      Service = {
        Type = "oneshot";
        Environment = "PATH=$PATH:${lib.makeBinPath [ pkgs.coreutils ]}";
        ExecStart = (pkgs.writeShellApplication {
          name = "sops2dots";
          text = ''
            cp -f "$XDG_RUNTIME_DIR/secrets/${
              config.sops.secrets."homedots/.netrc".name
            }" "${homeDirectory}/"
          '';
        }) + "/bin/sops2dots";
      };
      Install.WantedBy = [ "default.target" ];
    };
```
