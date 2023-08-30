From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 03:48:08 +0000
Message-ID: <252244.rc1309600089@nixpkgs.nixlore.dev>
In-Reply-To: <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.patch.685ad962ca44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1309600089
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -9,8 +9,13 @@ lib.makeScope pkgs.newScope (self:
> [...]
> -        QuartzCore WebKit;
> +        Accelerate AppKit Carbon Cocoa GSS ImageCaptureCore ImageIO IOKit OSAKit
> +        Quartz QuartzCore WebKit;
> +
> +      UniformTypeIdentifiers =
> +        if lib.versionAtLeast pkgs.stdenv.hostPlatform.darwinMinVersion "11"
> +          then pkgs.darwin.apple_sdk.frameworks.UniformTypeIdentifiers
> +          else null;

Please **get rid** of `null`ities. 
It is deprecated and serves no purpose besides heisenbugging the code. I will save you a Google trip:

https://archive.is/5WnHy
https://archive.ph/DP923
https://www.youtube.com/watch?v=e0tstsbD4Ro

Indeed, this same Emacs derivation was plagued with `null`s:

https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1564348451

> Next, I plan to remove the `? null's`. This will require including Boolean guards like `fancylibSupport ? false, fancylib`.

https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567661913

> I think you accidentally fixed a packaging bug where gpm wasn't enabled even though withGpm was set to true

Do something like

```
enableUniformTypeIdentifiers ? (stdenv.isDarwin && lib.versionAtLeast pkgs.stdenv.hostPlatform.darwinMinVersion "11"),
```

and use it to control the inclusion of `UniformTypeIdentifiers` in the code.
