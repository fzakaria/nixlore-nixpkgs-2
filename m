From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Tue, 04 Jan 2022 09:06:53 +0000
Message-ID: <153441.rc777922147@nixpkgs.nixlore.dev>
In-Reply-To: <153441.patch.a655bc02a78c@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev> <153441.patch.a655bc02a78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#discussion_r777922147
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -15,8 +15,17 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ''
>      runHook preBuild
> -
> -    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared \
> +    ${if stdenv.isDarwin then ''

```suggestion
    ${if stdenv.hostPlatform.system == "aarch64-darwin" then ''
```
