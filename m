From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Thu, 09 Sep 2021 21:33:23 +0000
Message-ID: <124378.rc705713397@nixpkgs.nixlore.dev>
In-Reply-To: <124378.rc699984526@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.rc699984526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r705713397
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,69 @@
> [...]
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
> +
> +  inherit nativeBuildInputs buildInputs;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    patchShebangs .
> +    make buildoss

Cockroach's makefile is, uh, _cursed_ is probably the best word here really. eg. one thing it does is autodetect the number of cores and set various makeflags on its own, I'm not sure how that will interact with the standard nix machinery.
