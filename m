From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: fix aarch64-darwin
Date: Tue, 30 Nov 2021 20:00:52 +0000
Message-ID: <147603.rc759617160@nixpkgs.nixlore.dev>
In-Reply-To: <147603.patch.f2ced99ef8c3@nixpkgs.nixlore.dev>
References: <147603@nixpkgs.nixlore.dev> <147603.patch.f2ced99ef8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147603#discussion_r759617160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24793,7 +24793,9 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks)
>        AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
>        ImageCaptureCore GSS ImageIO;
> -    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
> +    UniformTypeIdentifiers = if stdenv.isAarch64 then darwin.apple_sdk.frameworks.UniformTypeIdentifiers else null;
> +    sigtool = if stdenv.isAarch64 then darwin.sigtool else null;

Are those really not available on other platforms?
