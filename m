From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Mon, 08 Feb 2021 23:13:59 +0000
Message-ID: <108750.rc572444238@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc572138099@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc572138099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r572444238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,23 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkg-config, wxGTK30, glib, pcre, m4, bash,
> -  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin }:
> +  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin,

> Looks like it's optional? What would be the correct way to request an optional package here?
Cocoa ? [] ?

```
buildInputs = lib.optionals stdenv.isDarwin [ Cocoa ];
```
