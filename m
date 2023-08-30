From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 05:08:11 +0000
Message-ID: <252244.rc1309665215@nixpkgs.nixlore.dev>
In-Reply-To: <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1309665215
X-GitHub-Login: tnytown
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

`UniformTypeIdentifiers` isn't present on 10.12, so I have to explicitly inherit from `apple_sdk_11_0` here.
