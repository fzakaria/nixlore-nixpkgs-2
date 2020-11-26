From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: fix build with clang
Date: Thu, 26 Nov 2020 06:38:13 +0000
Message-ID: <104925.rc530800847@nixpkgs.nixlore.dev>
In-Reply-To: <104925.patch.79698482665d@nixpkgs.nixlore.dev>
References: <104925@nixpkgs.nixlore.dev> <104925.patch.79698482665d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104925#discussion_r530800847
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfaketime/default.nix b/pkgs/development/libraries/libfaketime/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./no-date-in-gzip-man-page.patch
> -  ];
> +  ] ++ (lib.optionals (stdenv.cc.isClang) [

```suggestion
  ] ++ (lib.optionals stdenv.cc.isClang [
```
