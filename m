From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: better error message if an attr-set of options is expected
Date: Thu, 11 Mar 2021 11:42:58 +0000
Message-ID: <115919.rc592291578@nixpkgs.nixlore.dev>
In-Reply-To: <115919.patch.e878fc4aac3a@nixpkgs.nixlore.dev>
References: <115919@nixpkgs.nixlore.dev> <115919.patch.e878fc4aac3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115919#discussion_r592291578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -361,6 +361,17 @@ rec {
> [...]
> +                throw ''
> +                  You're trying to declare a value of type `${builtins.typeOf module.${attr}}'
> +                  rather than an attribute-set for the option
> +                  `${builtins.concatStringsSep "." prefix}'!
> +
> +                  This usually happens if `${builtins.concatStringsSep "." prefix}' has option
> +                  definitions inside that are not matched. Please check how to properly define
> +                  this option by e.g. referring to `configuration.nix(5)'!

```suggestion
                  this option by e.g. referring to `man 5 configuration.nix'!
```
I think it wouldn't be bad to explicitly mention that it is a manpage.
