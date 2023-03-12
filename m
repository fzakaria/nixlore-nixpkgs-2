From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Sun, 12 Mar 2023 22:36:49 +0000
Message-ID: <217707.rc1133334690@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.023212ced577@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.023212ced577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1133334690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
> @@ -0,0 +1,894 @@
> [...]
> +    sha256 = "0pd0dggl3w4bv5i5h0s1wrc8hr66n4hkv3zlklarwfdhc692fqal";
> +    buildInputs = with self; [ libterminfo ];
> +    NIX_CFLAGS_COMPILE = [
> +      "-D__scanflike(a,b)="
> +      "-D__va_list=va_list"
> +      "-D__warn_references(a,b)="
> +    ] ++ lib.optional stdenv.isDarwin "-D__strong_alias(a,b)=";
> +    #propagatedBuildInputs = with self; compatIfNeeded;

```suggestion
```
