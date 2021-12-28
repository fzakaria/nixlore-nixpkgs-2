From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Tue, 28 Dec 2021 23:54:46 +0000
Message-ID: <133984.rc776106970@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc729493163@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc729493163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r776106970
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
> @@ -1,66 +1,375 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    postgresql = {
> +      database = mkOption {
> +        type = types.str;
> +        default = "${srv}.sr.ht";

It already defaults to using a Unix socket, that is the database name, see `connection-string` for the setting:
https://github.com/NixOS/nixpkgs/pull/133984/files#diff-a127fd4ad88f2565d8c3327e69d6db4ececc6dd9e90d18124c18b611e873ce8eR247-R249
