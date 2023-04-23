From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 23 Apr 2023 22:25:41 +0000
Message-ID: <187507.rc1174661844@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1174661844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -1,12 +1,33 @@
> [...]
> -with lib;
> +  steam-gamescope = pkgs.writeShellScriptBin "steam-gamescope" ''
> +        ${let
> +          exports = builtins.attrValues (builtins.mapAttrs (n: v: "export ${n}=${v}") cfg.gamescopeSession.env);
> +        in
> +          builtins.concatStringsSep "\n" exports}
> +          gamescope --steam ${toString cfg.gamescopeSession.args} -- steam -tenfoot -pipewire-dmabuf
> +      '';

```suggestion
  steam-gamescope = let
    exports = builtins.attrValues (builtins.mapAttrs (n: v: "export ${n}=${v}") cfg.gamescopeSession.env);
  in
    pkgs.writeShellScriptBin "steam-gamescope" ''
      ${builtins.concatStringsSep "\n" exports}
      gamescope --steam ${toString cfg.gamescopeSession.args} -- steam -tenfoot -pipewire-dmabuf
    '';
```
