From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Wed, 04 Jan 2023 18:11:03 +0000
Message-ID: <180653.rc1061759034@nixpkgs.nixlore.dev>
In-Reply-To: <180653.patch.83f225ecbf5a@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.patch.83f225ecbf5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1061759034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/spicy/default.nix b/pkgs/development/tools/parsing/spicy/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  zlib,
> +  python3
> +}:
> +let
> +  version = "1.5.2";
> +in stdenv.mkDerivation {
> +  pname = "spicy";
> +  inherit version;

```suggestion
{ lib
, stenv
, fetchFromGitHub
, cmake
, bison
, flex
, zlib
, python3
}:
 
stdenv.mkDerivation rec {
  pname = "spicy";
  version = "1.5.2";
```
