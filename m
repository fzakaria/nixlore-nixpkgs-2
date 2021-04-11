From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Sun, 11 Apr 2021 16:27:44 +0000
Message-ID: <118906.rc611212743@nixpkgs.nixlore.dev>
In-Reply-To: <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev> <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#discussion_r611212743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -118,12 +130,13 @@ with frameworks; with libs; {
> [...]
>    CoreServices        = { inherit CFNetwork CoreFoundation CoreAudio CoreData DiskArbitration Security NetFS OpenDirectory ServiceManagement; };
> +  Foundation          = { inherit libobjc CoreFoundation CoreGraphics Security ApplicationServices; };
>    IOBluetooth         = { inherit CoreBluetooth IOKit; };
> -  JavaVM              = {};
> +  JavaVM              = { inherit Foundation AppKit; };
>    OpenDirectory       = {};
> -  Quartz              = { inherit QuartzCore QuickLook QTKit; };
> +  Quartz              = { inherit QuartzCore QuickLook QTKit AppKit Cocoa ImageCaptureCore; };

```suggestion
  Quartz              = { inherit AppKit Cocoa ImageCaptureCore QuartzCore QuickLook QTKit; };
```
