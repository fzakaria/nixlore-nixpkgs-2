From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Thu, 15 Dec 2022 02:25:16 +0000
Message-ID: <200977.rc1049152009@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1049095723@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1049095723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1049152009
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  postPatch = ''
> +    cp ${./Cargo.lock} src/Cargo.lock
> +  '';
> +
> +  cargoRoot = "src";
> +
> +  preConfigure = ''

I actually was trying to go with something like 3 initially, but then decided to just copy what the vanilla C-based `dmenu` was doing in its build: https://github.com/NixOS/nixpkgs/blob/d0a1a0f243138978b1d258056eb5988787da7aac/pkgs/applications/misc/dmenu/default.nix#L21-L23

But I agree, `installFlags` seems more sensible. Let me see if I can get it working.
