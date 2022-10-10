From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Mon, 10 Oct 2022 10:35:08 +0000
Message-ID: <194207.rc991142685@nixpkgs.nixlore.dev>
In-Reply-To: <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r991142685
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -131,10 +143,26 @@ let
> [...]
> +      '';
> +    };
> +
> +    perlPackageOverrides = mkOption {
> +      default = const {};
> +      type = overrideFnType;
> +      description = lib.mdDoc ''
> +        **Deprecated.** Use `overlays` instead!

I couldn't find documentation that describes an alternative. I also try to keep a safe distance from perl, but a search for `perlPackageOverrides` should have been sufficient to find such docs. `perl.section.md` does not mention `override` or `overlay` either.

```suggestion
        A function that takes the final set of Perl packages and returns an attribute set of packages to add or change.
```
