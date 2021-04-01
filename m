From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:44:34 +0000
Message-ID: <118269.rc605871818@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.42cff73feb70@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.42cff73feb70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605871818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wdfs/default.nix b/pkgs/tools/filesystems/wdfs/default.nix
> @@ -1,18 +1,25 @@
> -{lib, stdenv, fetchurl, glib, neon, fuse, pkg-config}:
> +{lib, stdenv, fetchurl, glib, neon, fuse, autoreconfHook, pkg-config}:
>  
>  stdenv.mkDerivation {
>    name = "wdfs-fuse-1.4.2";
>    src = fetchurl {
>      url = "http://noedler.de/projekte/wdfs/wdfs-1.4.2.tar.gz";

```suggestion
stdenv.mkDerivation rec {
  pname = "wdfs-fuse";
  version = "1.4.2"

  src = fetchurl {
    url = "http://noedler.de/projekte/wdfs/wdfs-${version}.tar.gz";
```
