From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 13:09:40 +0000
Message-ID: <219155.rc1123072800@nixpkgs.nixlore.dev>
In-Reply-To: <219155.patch.69b87ae0ec53@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.patch.69b87ae0ec53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123072800
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
> @@ -22,25 +25,23 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
>      sha256 = "sha256-g2c8aFuRD7fTnx8o7uWvvvtxwFeY/DUKw78biF4e+qE=";
>    };
>  
> -  depsBuildBuild = [
> -    pkg-config
> -  ];

`pkgsCross.aarch64-multiplatform.libsoup_3`

```
libsoup-aarch64-unknown-linux-gnu> Build-time dependency gi-docgen found: NO (tried pkgconfig and cmake)
libsoup-aarch64-unknown-linux-gnu> Looking for a fallback subproject for the dependency gi-docgen
libsoup-aarch64-unknown-linux-gnu> docs/reference/meson.build:14:0: ERROR: Automatic wrap-based subproject downloading is disabled
```
