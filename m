From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Thu, 15 Dec 2022 03:19:22 +0000
Message-ID: <200977.rc1049175725@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1049095723@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1049095723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1049175725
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

Cool, updated to use `installFlags`. I think the first time I was trying to use `makeFlags` and couldn't figure out why it wasn't working -- thanks for suggesting the right way.
