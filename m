From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygltf: inline in draco
Date: Sun, 25 Jun 2023 13:57:30 +0000
Message-ID: <239641.rc1241195589@nixpkgs.nixlore.dev>
In-Reply-To: <239641.patch.fc46c32f4552@nixpkgs.nixlore.dev>
References: <239641@nixpkgs.nixlore.dev> <239641.patch.fc46c32f4552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239641#discussion_r1241195589
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/draco/default.nix b/pkgs/development/libraries/draco/default.nix
> @@ -9,20 +9,31 @@
> [...]
>  , eigen
>  , ghc_filesystem
> -, tinygltf
>  }:
>  
>  let
>    cmakeBool = b: if b then "ON" else "OFF";
> +  tinygltf = stdenv.mkDerivation (finalAttrs: {

After this you can simply write in all-packages.nix:

```nix
draco =  callPackage ../development/libraries/draco {
   tinygltf = callPackage ../development/libraries/draco/tinygltf.nix {};
. . . 
};
```
