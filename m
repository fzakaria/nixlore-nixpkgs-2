From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Fri, 12 May 2023 15:36:49 +0000
Message-ID: <231062.rc1192526649@nixpkgs.nixlore.dev>
In-Reply-To: <231062.rc1192476389@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.rc1192476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1192526649
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4736,8 +4736,10 @@ with pkgs;
> [...]
>    espanso = callPackage ../applications/office/espanso {
> -    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation;
> -    openssl = openssl_1_1;
> +    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation IOKit Kernel;
> +  };
> +  espanso-wayland = espanso.override {
> +    waylandSupport = true;
>    };

As per [the espanso documentation](https://espanso.org/docs/install/linux/#wayland-compile), you can only compile with either X11 or Wayland support, not both at the same time.
