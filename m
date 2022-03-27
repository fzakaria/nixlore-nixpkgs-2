From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: honor systemdSupport
Date: Sun, 27 Mar 2022 10:43:39 +0000
Message-ID: <161010.rc835887181@nixpkgs.nixlore.dev>
In-Reply-To: <161010.patch.5f9ce130b2f9@nixpkgs.nixlore.dev>
References: <161010@nixpkgs.nixlore.dev> <161010.patch.5f9ce130b2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161010#discussion_r835887181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -204,9 +209,11 @@ let
>        sed -i -e 's@"\(#!\)\?.*xdg-@"\1${xdg-utils}/bin/xdg-@' \
>          chrome/browser/shell_integration_linux.cc
>  
> +'' + lib.optionalString systemdSupport ''
>        sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
>          device/udev_linux/udev?_loader.cc

```suggestion
```
