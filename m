From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:17:13 +0000
Message-ID: <217428.rc1257462900@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200877858@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200877858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257462900
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/cc.nix b/pkgs/development/compilers/emscripten/cc.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dontBuild = true;
> +  dontConfigure = true;
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  unpackPhase = ''
> +    src=$PWD

This is okay, the point is to forgo upacking (since there is no source), but `src` needs to be set to something. `sourceRoot` only controls the working directory which is irrelevant here.
