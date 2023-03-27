From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: fix build on x86_64-darwin
Date: Mon, 27 Mar 2023 14:16:06 +0000
Message-ID: <223386.rc1149314610@nixpkgs.nixlore.dev>
In-Reply-To: <223386.patch.6023e3583784@nixpkgs.nixlore.dev>
References: <223386@nixpkgs.nixlore.dev> <223386.patch.6023e3583784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223386#discussion_r1149314610
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28669,9 +28669,7 @@ with pkgs;
>    };
>    audaciousQt5 = audacious;
>  
> -  audacity = darwin.apple_sdk_11_0.callPackage ../applications/audio/audacity {
> -    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudioKit;
> -  };
> +  audacity = callPackage ../applications/audio/audacity { };

This approach allows to override inputs independently.
```suggestion
  audacity = callPackage ../applications/audio/audacity {
    inherit (darwin.apple.frameworks) AppKit CoreAudioKit;
  };
```
