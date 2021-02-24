From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags: init at 3.5.0.30
Date: Wed, 24 Feb 2021 13:59:42 +0000
Message-ID: <114190.rc581980813@nixpkgs.nixlore.dev>
In-Reply-To: <114190.rc581926000@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev> <114190.rc581926000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190#discussion_r581980813
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ags/default.nix b/pkgs/games/ags/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    "-Wno-dev" # kill dev warnings that are useless for packaging
> +  ];
> +
> +  # copy files that are typically fetched by git
> +  preConfigure = ''
> +    mkdir -p _deps
> +    cp -a $libAllegro _deps/allegro_content-src
> +    cp -a $libOgg _deps/ogg_content-src

To make that work, we'd need to extract the archive because `${libogg.src}` points to the actual tarball as far as I can see. It expands to this on my machine:

`/nix/store/scffjlryqdb6d3y2c39pnb8cidm8qm1y-libogg-1.3.4.tar.xz`

Extracting is not a problem, but it makes libogg a moving target for the build, and cmake wants to find that lib in:

`_deps/ogg_content-src`

I could use the `--transform` argument with tar to rename the output directory on the fly; however, that feels brittle because the upstream libogg version will certainly increment to 1.3.x over time, so the substitution would fail in that case.

Also, your suggestion applies to the other libs as well (except for allegro which is patched by the vendor). If we go this route, it would probably make sense to do the same with all of them. Open to suggestions on how to fix that versioning issue.
