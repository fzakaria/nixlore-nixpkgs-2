From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: fix broken linking on darwin
Date: Tue, 22 Feb 2022 22:09:53 +0000
Message-ID: <161416.rc812401348@nixpkgs.nixlore.dev>
In-Reply-To: <161416.patch.2c3c3072502a@nixpkgs.nixlore.dev>
References: <161416@nixpkgs.nixlore.dev> <161416.patch.2c3c3072502a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161416#discussion_r812401348
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
>      "-std=c++17"
>    ];
>  
> -  LDFLAGS = lib.optional stdenv.cc.isClang [
> +  LDFLAGS = lib.optional (stdenv.cc.isClang && !stdenv.isDarwin) [
>      "-lc++fs"
>    ];

Doesn't seem darwin-specific. Likely not needed after clang was bumped to version 11 on all platforms.
```suggestion
```
