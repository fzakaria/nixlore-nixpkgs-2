From: "NetForceExplorer" <NetForceExplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Mon, 16 Aug 2021 16:53:47 +0000
Message-ID: <134067.rc689702405@nixpkgs.nixlore.dev>
In-Reply-To: <134067.rc689579340@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.rc689579340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r689702405
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  configureFlags = [
> +    "--disable-debug"
> +    "--with-bundled-t1lib=yes"
> +  ];
> +
> +  preConfigure = ''
> +    configureFlags="$configureFlags --enable-grace-home=$out"
> +  '';

Hi,

I used this preconfigure hook as a solution for a specific problem. The variable $out is not evaluated if it's in the configureFlags (of course I use double-quotes). If I add $out in preConfigure it works and is evaluated. Does the usage of preConfigure impose problems?
