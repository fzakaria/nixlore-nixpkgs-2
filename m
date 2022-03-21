From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Mon, 21 Mar 2022 20:41:37 +0000
Message-ID: <165161.rc831524894@nixpkgs.nixlore.dev>
In-Reply-To: <165161.patch.b3529accfb22@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev> <165161.patch.b3529accfb22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#discussion_r831524894
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -18,7 +18,7 @@
>  , hunspell, libevent, libstartup_notification
>  , libvpx
>  , libwebp
> -, icu, libpng, glib, pciutils
> +, icu, libpng_apng, glib, pciutils

This isn't actually needed, since `libpng_apng = libpng.override { apngSupport = true; };` and `apngSupport ? true` in `pkgs/development/libraries/libpng/default.nix`.

Also:
```
  firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
    callPackage = newScope {
      inherit (rustPackages) cargo rustc;
      libpng = libpng_apng;
      gnused = gnused_422;
      inherit (darwin.apple_sdk.frameworks) CoreMedia ExceptionHandling
                                            Kerberos AVFoundation MediaToolbox
                                            CoreLocation Foundation AddressBook;
      inherit (darwin) libobjc;
    };
  });
```
same is true for `thunderbirdPackages`.

8164d28315eae1b0cb4aeb26f7dc3334e6ff9e69 is the commit that enabled apng by default in 2015. So how about you drop this commit from this PR and I drop `libpng_apng` from nixpkgs?
