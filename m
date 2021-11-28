From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glfw: 3.3.4 -> 3.3.5 and fix linkage with X11
Date: Sun, 28 Nov 2021 20:05:02 +0000
Message-ID: <147601.rc757944237@nixpkgs.nixlore.dev>
In-Reply-To: <147601.patch.95d7a591ea99@nixpkgs.nixlore.dev>
References: <147601@nixpkgs.nixlore.dev> <147601.patch.95d7a591ea99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147601#discussion_r757944237
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -6,17 +6,17 @@
> [...]
>      repo = "GLFW";
>      rev = version;
> -    sha256 = "sha256-BP4wxjgm0x0E68tNz5eudkVUyBnXkQlP7LY3ppZunhw=";
> +    sha256 = "sha256-1KkzYclOLGqiV1/8BsJ3e+pXMQ6a+sjLwZ7mjSuxxbA=";
>    };
>  
> -  patches = lib.optional waylandSupport ./wayland.patch;
> +  patches = if waylandSupport then ./wayland.patch else ./x11.patch;

please add a comment about the necessity of the patch.
Can a user need both patches at the same time ? (for example when targetting XWayland ? I'm not familiar with glfw, it might not make sense.)

Note that would only minimally increase closure size as wayland support adds a dependency on libxkbcommon which brings libx11 and libxcb in already.
