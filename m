From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: added variant with Wayland support (Ozone flags)
Date: Thu, 25 Nov 2021 13:06:54 +0000
Message-ID: <142042.rc756874260@nixpkgs.nixlore.dev>
In-Reply-To: <142042.rc731316394@nixpkgs.nixlore.dev>
References: <142042@nixpkgs.nixlore.dev> <142042.rc731316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142042#discussion_r756874260
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9242,6 +9242,10 @@ with pkgs;
>  
>    signal-desktop = callPackage ../applications/networking/instant-messengers/signal-desktop { };
>  
> +  signal-desktop-wayland = signal-desktop.override {

wouldn't it be better if there was a nixpkgs-wide flag for using ozone, and then making all the wrappers check if the current session is wayland before adding the ozone flags.
e.g.
```sh
if [ -n "$WAYLAND_DISPLAY" ]; then extraFlags="--enable-features=UseOzonePlatform --ozone-platform=wayland"; fi
```
