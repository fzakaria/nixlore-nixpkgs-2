From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: fix tests on ppc64
Date: Wed, 25 Nov 2020 01:18:47 +0000
Message-ID: <104742.rc530046437@nixpkgs.nixlore.dev>
In-Reply-To: <104742.patch.9682c1d0da2c@nixpkgs.nixlore.dev>
References: <104742@nixpkgs.nixlore.dev> <104742.patch.9682c1d0da2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104742#discussion_r530046437
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -246,7 +248,7 @@ in with pkgs; rec {
>        gcc --version
>  
>      '' + lib.optionalString (stdenv.hostPlatform.libc == "glibc") ''
> -      ldlinux=$(echo ${bootstrapTools}/lib/ld-linux*.so.?)
> +      ldlinux=$(echo ${bootstrapTools}/lib/${dynamicLinkerName})

```suggestion
      ldlinux=$(echo ${bootstrapTools}/lib/${builtins.baseNameOf binutils.dynamicLinker})
```
