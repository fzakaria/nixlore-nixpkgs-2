From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Sun, 15 Jan 2023 15:02:25 +0000
Message-ID: <209733.rc1070618194@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.68e10c242b23@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.68e10c242b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1070618194
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,41 @@
> [...]
> +        default = false;
> +        type = lib.types.bool;
> +        description = lib.mdDoc ''
> +          Whether to configure system to use qdmr.
> +          To grant access to a user, it must be part of dialout group:
> +          `users.users.alice.extraGroups = [ "dialout" ];`
> +        '';
> +      };

You can use:

```suggestion
      enable = lib.mkEnableOption (lib.mdDoc "qdmr");
```
