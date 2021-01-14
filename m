From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] darwin: check apple headers
Date: Thu, 14 Jan 2021 18:43:33 +0000
Message-ID: <109368.rc557611683@nixpkgs.nixlore.dev>
In-Reply-To: <109368.rc557457632@nixpkgs.nixlore.dev>
References: <109368@nixpkgs.nixlore.dev> <109368.rc557457632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109368#discussion_r557611683
X-GitHub-Login: SuperSandro2000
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

I don't think we should allow anything as an input which easily hides extra inputs which can are often errors. We rebuild everything here anyway.
