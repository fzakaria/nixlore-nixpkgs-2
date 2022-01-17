From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: Fix cross building
Date: Mon, 17 Jan 2022 14:43:51 +0000
Message-ID: <155374.rc786069650@nixpkgs.nixlore.dev>
In-Reply-To: <155374.patch.9049874ff1e7@nixpkgs.nixlore.dev>
References: <155374@nixpkgs.nixlore.dev> <155374.patch.9049874ff1e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155374#discussion_r786069650
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/uriparser/default.nix b/pkgs/development/libraries/uriparser/default.nix
> @@ -14,10 +14,10 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
>      "-DURIPARSER_BUILD_DOCS=OFF"
> -  ];
> +  ] ++ lib.optional (!doCheck) "-DURIPARSER_BUILD_TESTS=OFF";
>  
>    checkInputs = [ gtest ];
> -  doCheck = stdenv.targetPlatform.system == stdenv.hostPlatform.system;
> +  doCheck = stdenv.buildPlatform.system == stdenv.hostPlatform.system;

```suggestion
  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;;
```
