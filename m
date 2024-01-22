From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Mon, 22 Jan 2024 04:18:20 +0000
Message-ID: <259357.rc1461335598@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1461335598
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -6,134 +6,498 @@ let
> [...]
> +          AUTH_LDAP_BIND_PASSWORD=changemetoo
>          '';
>        };
>  
> -      user = mkOption {
> -        default = null;
> -        type = types.nullOr types.str;
> +      settings = mkOption {

Considering this isn't a freeform module, I think it's a bit overkill to use submodules for every single layer of nesting. It would be a lot cleaner and easier to deal with, if this was just a big attrset of options.

Could you rewrite it to work like this?

```nix
      settings = {
        listen = mkOption {
          type = types.listOf types.str;
          default = [ "127.0.0.1" "::1" ];
          description = lib.mdDoc ''
            The address(es) quasselcore will listen on.
          '';
        };
        ...
        ident = {
          enable = lib.mkEnableOption (lib.mdDoc "internal ident daemon.");
          ...
        };
        ...
      };
```
