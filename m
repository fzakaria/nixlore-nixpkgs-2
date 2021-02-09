From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] far2l: 2019-12-14 -> 2020-12-30
Date: Tue, 09 Feb 2021 00:42:35 +0000
Message-ID: <108750.rc572483152@nixpkgs.nixlore.dev>
In-Reply-To: <108750.rc572444473@nixpkgs.nixlore.dev>
References: <108750@nixpkgs.nixlore.dev> <108750.rc572444473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108750#discussion_r572483152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/far2l/default.nix b/pkgs/applications/misc/far2l/default.nix
> @@ -1,29 +1,23 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkg-config, wxGTK30, glib, pcre, m4, bash,
> -  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, darwin }:
> +  xdg-utils, gvfs, zip, unzip, gzip, bzip2, gnutar, p7zip, xz, imagemagick, Cocoa?[],
> +  libuchardet, spdlog, xercesc, fmt, openssl, libssh, samba, neon, libnfs, libarchive }:

> I can't change Cocoa?[] to Cocoa because it won't build on my system then. Anonymous function called without required argument 'Cocoa'. I guess you gotta have darwin for that to work.

You need to specify it like 

``` 
748   aminal = callPackage ../applications/terminal-emulators/aminal {
749   | inherit (darwin.apple_sdk.frameworks) Carbon Cocoa Kernel;                                                                                                                          750   };
```

in top-level.

> I have no idea how codebase is supposed to compile against darwin. 

I tried building it against darwin and it is broken. I would suggest to remove all traces of Cocoa and add my next suggestion and then we can finally merge.
