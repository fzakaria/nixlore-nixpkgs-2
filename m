From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Thu, 06 Jul 2023 08:55:19 +0000
Message-ID: <241528.c1623252384@nixpkgs.nixlore.dev>
In-Reply-To: <241528@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#issuecomment-1623252384
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I have some extra code in my config's module for direnv to source the user's configuration also (which direnv normally does), might be worth including here. This is what configuration I install (in /etc/xdg/direnv as opposed to /etc/direnv):

```
    environment.etc = {
      "xdg/direnv/lib/nix-direnv.sh".source = mkIf cfg.enableNixDirenv "${pkgs.nix-direnv}/share/nix-direnv/direnvrc";

      # Also load user's config files
      "xdg/direnv/lib/zz-user.sh".text = ''
        direnv_config_dir_home="''${DIRENV_CONFIG_HOME:-''${XDG_CONFIG_HOME:-$HOME/.config}/direnv}"

        for lib in "$direnv_config_dir_home/lib/"*.sh; do
          source "$lib"
        done

        unset direnv_config_dir_home
      '';

      "xdg/direnv/direnvrc".text = ''
        direnv_config_dir_home="''${DIRENV_CONFIG_HOME:-''${XDG_CONFIG_HOME:-$HOME/.config}/direnv}"

        # load the global ~/.direnvrc if present
        if [[ -f $direnv_config_dir_home/direnvrc ]]; then
          # shellcheck disable=SC1090,SC1091
          source "$direnv_config_dir_home/direnvrc" >&2
        elif [[ -f $HOME/.direnvrc ]]; then
          # shellcheck disable=SC1090,SC1091
          source "$HOME/.direnvrc" >&2
        fi

        unset direnv_config_dir_home
      '';
    };
```
