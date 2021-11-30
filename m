From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flex: use fetchurl instead of fetchpatch to avoid extra depends
Date: Tue, 30 Nov 2021 18:53:21 +0000
Message-ID: <147678.rc759570761@nixpkgs.nixlore.dev>
In-Reply-To: <147678.patch.6c74a8a08f12@nixpkgs.nixlore.dev>
References: <147678@nixpkgs.nixlore.dev> <147678.patch.6c74a8a08f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147678#discussion_r759570761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
> @@ -13,11 +17,11 @@ stdenv.mkDerivation rec {
>  
>    # Also upstream, will be part of 2.6.5
>    # https://github.com/westes/flex/commit/24fd0551333e
> -  patches = [(fetchpatch {
> +  patches = [(fetchurl {
>      name = "glibc-2.26.patch";
>      url = "https://raw.githubusercontent.com/lede-project/source/0fb14a2b1ab2f82c"
>          + "/tools/flex/patches/200-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch";

This should use the full hash.

```suggestion
    url = "https://raw.githubusercontent.com/lede-project/source/0fb14a2b1ab2f82ce63f4437b062229d73d90516/tools/flex/patches/200-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch";
```
