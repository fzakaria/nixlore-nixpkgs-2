From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.rapidjson: fix build
Date: Tue, 09 Aug 2022 20:58:24 +0000
Message-ID: <185812.rc941796673@nixpkgs.nixlore.dev>
In-Reply-To: <185812.patch.9f980dee7f3a@nixpkgs.nixlore.dev>
References: <185812@nixpkgs.nixlore.dev> <185812.patch.9f980dee7f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185812#discussion_r941796673
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DGTEST_SOURCE_DIR=${gtest.dev}/include"
> +  ] ++ lib.optionals stdenv.hostPlatform.isStatic [
> +    "-DRAPIDJSON_BUILD_TESTS=OFF"

I'd suggest doing `doCheck = !stdenv.hostPlatform.isStatic;` down there :point_down: and making this

```
] ++ lib.optionals doCheck [
```
