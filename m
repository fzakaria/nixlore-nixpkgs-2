From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: fix cross-compile
Date: Sun, 10 Oct 2021 19:07:22 +0000
Message-ID: <141028.rc725683510@nixpkgs.nixlore.dev>
In-Reply-To: <141028.rc725395144@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev> <141028.rc725395144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028#discussion_r725683510
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -1,11 +1,16 @@
> [...]
> +  nativeBuildInputs = [ perl ];
>    buildInputs = [ perl ];
> -  preConfigure = "patchShebangs .";
> +  configurePhase = ''
> +    patchShebangs --build configure
> +    ./configure --prefix=$out --shell=${runtimeShell} --yes
> +  '';
> +  buildPhase = "patchShebangs --host .";

`patchShebangs --host .` doesn't seem to be necessary, since it happens automatically. The important thing is that the default `buildPhase` doesn't run, because it just runs the configure script again with the wrong arguments. The best way to do this is `dontBuild = true`. Here is the cleaned up version of this PR that I am using: https://github.com/NixOS/nixpkgs/commit/83671b6a70a7220ea5ef3fd0bd890e8f95d5db6b
