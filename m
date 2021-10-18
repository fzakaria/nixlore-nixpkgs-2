From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: added variant with Wayland support (Ozone flags)
Date: Mon, 18 Oct 2021 21:06:16 +0000
Message-ID: <142042.rc731316394@nixpkgs.nixlore.dev>
In-Reply-To: <142042.patch.692f8974d274@nixpkgs.nixlore.dev>
References: <142042@nixpkgs.nixlore.dev> <142042.patch.692f8974d274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142042#discussion_r731316394
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9242,6 +9242,10 @@ with pkgs;
>  
>    signal-desktop = callPackage ../applications/networking/instant-messengers/signal-desktop { };
>  
> +  signal-desktop-wayland = signal-desktop.override {

I'm not a big fan of adding `$pkg-wayland` variants to `all-packages.nix`. It would be nice if there was some consensus on this but I guess that's unlikely. Unfortunately a few other packages already seem to use that pattern (vs. using something like `useWayland ? config.wayland` which would probably be much better).

I'm also not sure for how long those flags will still be required as the platform should be detected automatically at some point (there are issues and patchsets regarding this, IIRC - e.g. https://chromium-review.googlesource.com/c/chromium/src/+/3188974).
