From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 24 Mar 2023 15:17:50 +0000
Message-ID: <221692.rc1147729037@nixpkgs.nixlore.dev>
In-Reply-To: <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1147729037
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/default.nix b/pkgs/applications/graphics/gscreenshot/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ] ++ (with python3Packages; [
> +    pillow
> +    pygobject3
> +    setuptools
> +    (lib.optional (!waylandSupport) xlib) # not needed for wayland build
> +  ]);
> +
> +  patches = [ ./0001-Changing-paths-to-be-nix-compatible.patch ];

the desktop item could use `makeDesktopItem` instead of patching the existing one.
