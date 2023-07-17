From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Mon, 17 Jul 2023 04:09:00 +0000
Message-ID: <243595.rc1264823179@nixpkgs.nixlore.dev>
In-Reply-To: <243595.rc1264748712@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev> <243595.rc1264748712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#discussion_r1264823179
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -327,9 +327,13 @@ stdenv.mkDerivation {
>      ++ lib.optional (cc.langFortran or false) ./fortran-hook.sh;
>  
>    postFixup =
> +    ''
> +      export isClang=${if isClang then "true" else "false"}

I updated it to be:
```
env.isClang = if isClang then "true" else "false";
```
I want it to be a string literal since it's used as the "true" and "false" shell commands in the shell script:
```
if @isClang@; then
  ...
else
  ...
fi
```
