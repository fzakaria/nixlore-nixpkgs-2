From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] darwin: check apple headers
Date: Thu, 14 Jan 2021 15:13:00 +0000
Message-ID: <109368.rc557468179@nixpkgs.nixlore.dev>
In-Reply-To: <109368.rc557457632@nixpkgs.nixlore.dev>
References: <109368@nixpkgs.nixlore.dev> <109368.rc557457632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109368#discussion_r557468179
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, appleDerivation, cpio, xnu, Libc, Libm, libdispatch, cctools, Libinfo
>  , dyld, Csu, architecture, libclosure, CarbonHeaders, ncurses, CommonCrypto
>  , copyfile, removefile, libresolv, Libnotify, libplatform, libpthread
> -, mDNSResponder, launchd, libutil, hfs, darling, darwin-stubs }:
> +, mDNSResponder, launchd, libutil, hfs, darling, darwin-stubs, ... }:

We explicitly overwrite all packages with `{ headersOnly = true; }` for Libsystem by default, it will input extra unexpected arguments. Using `...` can ignore them, and should not cause unnecessary rebuild if not use.  

https://github.com/NixOS/nixpkgs/blob/6cfc811f415638127d6d6952375a31c6cfe4459e/pkgs/os-specific/darwin/apple-source-releases/default.nix#L253-L259
