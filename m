From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Thu, 10 Mar 2022 10:15:31 +0000
Message-ID: <148550.rc823560069@nixpkgs.nixlore.dev>
In-Reply-To: <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r823560069
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,170 +1,159 @@
> [...]
> +
> +, colladaSupport ? true
> +, opencollada
> +
> +, spaceNavSupport ? stdenv.isLinux
> +, libspnav
> +
> +, waylandSupport ? false

Is wayland support mutually exclusive with X11 support? if not, I'd rather default this to `stdenv.isLinux`
