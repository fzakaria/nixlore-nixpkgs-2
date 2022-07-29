From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:26:49 +0000
Message-ID: <170215.rc933329443@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933329443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -308,7 +308,20 @@ in
>        gcc-unwrapped =
>          let makeStaticLibrariesAndMark = pkg:
>                lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
> -                .overrideAttrs (a: { pname = "${a.pname}-stage3"; });
> +                .overrideAttrs (a: {
> +                  pname = "${a.pname}-stage3";
> +                } // lib.optionalAttrs (self.stdenv.hostPlatform.isPower64
> +                                        && (a.pname == "libmpc" || a.pname == "mpfr")) {

```suggestion
                } // lib.optionalAttrs (self.stdenv.hostPlatform.isPower64 && (a.pname == "libmpc" || a.pname == "mpfr")) {
```
