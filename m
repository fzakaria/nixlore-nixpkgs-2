From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] XMP: add Darwin support
Date: Thu, 13 Apr 2023 07:51:37 +0000
Message-ID: <224838.rc1165141011@nixpkgs.nixlore.dev>
In-Reply-To: <224838.patch.fcb0ec3f59d5@nixpkgs.nixlore.dev>
References: <224838@nixpkgs.nixlore.dev> <224838.patch.fcb0ec3f59d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224838#discussion_r1165141011
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34955,7 +34955,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa;
>    };
>  
> -  xmp = callPackage ../applications/audio/xmp { };
> +  xmp = callPackage ../applications/audio/xmp {
> +    inherit (darwin.apple_sdk.frameworks) AudioUnit;
> +    inherit (darwin.apple_sdk.frameworks) CoreAudio;

```suggestion
    inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio;
```
