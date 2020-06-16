From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tpm2-tss: 2.3.2 -> 2.4.1
Date: Tue, 16 Jun 2020 12:53:10 +0000
Message-ID: <90595.rc440825420@nixpkgs.nixlore.dev>
In-Reply-To: <90595.rc440792146@nixpkgs.nixlore.dev>
References: <90595@nixpkgs.nixlore.dev> <90595.rc440792146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90595#discussion_r440825420
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -1,35 +1,28 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "tpm2-tss";
> -  version = "2.3.2";
> +  version = "2.4.1";
>  
>    src = fetchurl {

I'm all in favor of using `fetchFromGitHub`, unfortunately the `autoreconfHook` seems to fail for me:
```
configure.ac:21: error: possibly undefined macro: AC_SUBST
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
```

This happens for both `tss` and `abrmd`, yet to figure out a solution. In the meantime I'd vouch for using release tarballs.
