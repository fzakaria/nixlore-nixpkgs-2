From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 24 Mar 2023 18:07:33 +0000
Message-ID: <221692.rc1147913150@nixpkgs.nixlore.dev>
In-Reply-To: <221692.rc1147912194@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.rc1147912194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1147913150
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/default.nix b/pkgs/applications/graphics/gscreenshot/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      slop
> +      xclip
> +    ] ++ (with python3Packages; [
> +      pillow
> +      pygobject3
> +      setuptools
> +      (lib.optional (!waylandSupport) xlib) # not needed for wayland build
> +    ]);

And about the logic itself, does that mean that `python3Packages.xlib` is only needed if _not_ building for wayland? I would imagine it is instead necessary if `x11Support` is turned on.
