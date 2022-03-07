From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Mon, 07 Mar 2022 13:52:52 +0000
Message-ID: <161052.rc820722890@nixpkgs.nixlore.dev>
In-Reply-To: <161052.rc820711178@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.rc820711178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r820722890
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,71 +1,77 @@
> [...]
> +    pango
> +    libdrm
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    nodePackages.typescript
> +  ] ++ lib.optionals stdenv.isLinux [

I don't have a Mac to test it. In [Readme](https://github.com/H-M-H/Weylus#building) it says that

> On Linux some additional dependencies are required to build Weylus. On Debian or Ubuntu they can be installed via:

So I guess these deps are not needed on Mac. But I don't really know.
