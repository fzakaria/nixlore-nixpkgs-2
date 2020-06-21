From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracy: add capture and update binaries
Date: Sun, 21 Jun 2020 17:47:27 +0000
Message-ID: <91229.rc443241521@nixpkgs.nixlore.dev>
In-Reply-To: <91229.patch.84871fb98265@nixpkgs.nixlore.dev>
References: <91229@nixpkgs.nixlore.dev> <91229.patch.84871fb98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91229#discussion_r443241521
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -1,34 +1,38 @@
> -{ stdenv, lib, darwin, fetchFromGitHub, tbb, gtk2, glfw, pkgconfig, freetype, Carbon, AppKit }:
> +{ stdenv, lib, darwin, fetchFromGitHub, tbb, gtk2, glfw, pkgconfig, freetype, Carbon, AppKit, capstone }:
>  
>  stdenv.mkDerivation rec {
> -  name    = "tracy-${version}";
> -  version = "0.6.3";
> +  name = "tracy-${version}";

Maybe switch to `pname`

```suggestion
  pname = "tracy";
```

while at it?
