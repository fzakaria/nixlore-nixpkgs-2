From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tijolo: init at 0.7.3
Date: Sun, 16 Jul 2023 13:51:21 +0000
Message-ID: <243768.rc1264688464@nixpkgs.nixlore.dev>
In-Reply-To: <243768.rc1264682656@nixpkgs.nixlore.dev>
References: <243768@nixpkgs.nixlore.dev> <243768.rc1264682656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243768#discussion_r1264688464
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tijolo/default.nix b/pkgs/applications/editors/tijolo/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [ wrapGAppsHook ]
> +    ++ lib.optionals stdenv.isDarwin [ desktopToDarwinBundle ];
> +  buildInputs = [ vte libgit2 gtksourceview4 editorconfig-core-c ];
> +
> +  format = "make";
> +  shardsFile = ./tijolo-shards.nix;
> +
> +  doCheck = false;

Because this test rule is broken in nix:
```
test:
	# Some tests need en_US locale to pass on string to float convertions: "1.23" vs "1,23".
	@if [ "$$(uname -s)" == "Darwin" ]; then\
	  GC_DONT_GC=1 crystal spec;\
	else\
	  GC_DONT_GC=1 LC_ALL=en_US.UTF8 xvfb-run crystal spec;\
	fi
```
`xvfb-run - command not found`
I tried to add `xvfb-run` in `buildInputs` but for some reason it didn't work.
