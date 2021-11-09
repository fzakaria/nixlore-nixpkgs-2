From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Tue, 09 Nov 2021 13:10:42 +0000
Message-ID: <136921.rc745600485@nixpkgs.nixlore.dev>
In-Reply-To: <136921.rc745486044@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.rc745486044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r745600485
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,178 @@
> [...]
> +      --argv0 factor \
> +      --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:${lib.makeLibraryPath runtimeLibs} \
> +      --prefix PATH : ${lib.getBin graphviz}/bin
> +  '';
> +
> +  wrapFactor = runtimeLibs:
> +    runCommand (lib.appendToName "with-libs" interpreter).name {
> +      nativeBuildInputs = [ makeWrapper gdk-pixbuf ];

I am using its setup-hook function and wasn't sure, whether to use the compile-time or run-time package.
