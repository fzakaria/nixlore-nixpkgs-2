From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 23:07:47 +0000
Message-ID: <119719.rc619721188@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619721188
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +
> +    initialAdminPassword = mkOption {
> +      example = "someStrongPass";
> +      type = types.str;
> +      description = ''
> +        Seafile Seahub Admin Account initial password.
> +        Should be change via Seahub web front-end.

This is mostly a matter of taste and I'd be interested in the opinion of other maintainers, but I'd consider it more in-line with the NixOS philosophy if admin passwords are supplied in a hashed form and always reflect the currently set one, instead of just the initial one that's changed later in an imperative way.
