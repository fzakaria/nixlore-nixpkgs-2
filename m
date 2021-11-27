From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: added variant with Wayland support (Ozone flags)
Date: Sat, 27 Nov 2021 00:50:32 +0000
Message-ID: <142042.rc757724268@nixpkgs.nixlore.dev>
In-Reply-To: <142042.rc731316394@nixpkgs.nixlore.dev>
References: <142042@nixpkgs.nixlore.dev> <142042.rc731316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142042#discussion_r757724268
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

I think we can use this almost everywhere:

```bash
${NIXOS_OZONE:+${WAYLAND_DISPLAY:+ --enable-features=UseOzonePlatform --ozone-platform=wayland}}
```

This would add the flags only under wayland and only if NIXOS_OZONE is set to some value. No feature flags needed and thus no extra compiling.
