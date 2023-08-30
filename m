From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 14:01:29 +0000
Message-ID: <252244.rc1310333705@nixpkgs.nixlore.dev>
In-Reply-To: <252244.rc1309665215@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.rc1309665215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1310333705
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -9,8 +9,9 @@ lib.makeScope pkgs.newScope (self:
>  
>        inherit (pkgs.darwin) sigtool;
>        inherit (pkgs.darwin.apple_sdk.frameworks)
> -        AppKit Carbon Cocoa GSS ImageCaptureCore ImageIO IOKit OSAKit Quartz
> -        QuartzCore WebKit;
> +        Accelerate AppKit Carbon Cocoa GSS ImageCaptureCore ImageIO IOKit OSAKit
> +        Quartz QuartzCore WebKit;
> +      inherit (pkgs.darwin.apple_sdk_11_0.frameworks) UniformTypeIdentifiers;

If we need the newer SDK here, please use the newer SDK for everything (pkgs.darwin.apple_sdk_11_0.callPackage too).
