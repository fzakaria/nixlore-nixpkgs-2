From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Sat, 18 Mar 2023 15:23:01 +0000
Message-ID: <221692.rc1141034237@nixpkgs.nixlore.dev>
In-Reply-To: <221692.rc1141000219@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.rc1141000219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1141034237
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29552,6 +29552,12 @@ with pkgs;
>  
>    grisbi = callPackage ../applications/office/grisbi { gtk = gtk3; };
>  
> +  gscreenshot = callPackage ../applications/graphics/gscreenshot {
> +    inherit (python310Packages) buildPythonApplication pillow pygobject3
> +    setuptools xlib;
> +    inherit xclip xdg-utils;
> +  };

1. I had those default to `null` because they used to be not entirely essential when I first packaged it, though it seems that has since changed.
2. Just tried it, `python3` works just fine.
3. What I was initially thinking with this was to package an X11 version and a Wayland version, which would maybe require explicit `callPackage` arguments. Would this be appropriate? Would there be a more idiomatic way?

I'll push the changes for these, but I'd still very much like to ask for someone's input on how to best do this.
