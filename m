From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glfw: 3.3.4 -> 3.3.5 and fix linkage with X11
Date: Mon, 29 Nov 2021 09:27:25 +0000
Message-ID: <147601.rc758172309@nixpkgs.nixlore.dev>
In-Reply-To: <147601.rc757944237@nixpkgs.nixlore.dev>
References: <147601@nixpkgs.nixlore.dev> <147601.rc757944237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147601#discussion_r758172309
X-GitHub-Login: McSinyx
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

> please add a comment about the necessity of the patch.

Done!

> Can a user need both patches at the same time? (for example when targetting XWayland?)

IIUC the Wayland patch is apply for a file that's only compiled when Wayland support is specified and the X11 patch only affects linking instructions for building for X11, and XWayland is for running the X11 build on Wayland, so the two patches should be mutually exclusive.
