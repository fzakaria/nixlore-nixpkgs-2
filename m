From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 05:46:55 +0000
Message-ID: <234615.rc1233553256@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233339035@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233339035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233553256
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -3,12 +3,94 @@
> [...]
> +        default = true;
> +        description = lib.mdDoc "Add `user-db:user` at the beginning of the profile.";
> +      };
> +
> +      databases = lib.mkOption {
> +        type = with lib.types; listOf (oneOf [
> +          path
> +          package

The path is writen to the profile as a file-db. Do I need to make sure it's a file? I thought the user should ensure that it's a valid dconf database.
