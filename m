From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Mon, 21 Nov 2022 16:56:38 +0000
Message-ID: <201937.rc1028303416@nixpkgs.nixlore.dev>
In-Reply-To: <201937.rc1027317299@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev> <201937.rc1027317299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#discussion_r1028303416
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/netlify-cli/generate.sh b/pkgs/development/web/netlify-cli/generate.sh
> @@ -2,13 +2,13 @@
>  set -eu -o pipefail
>  cd "$( dirname "${BASH_SOURCE[0]}" )"
>  rm -f ./node-env.nix
> -src="$(nix-build --expr '(import ../../../.. {}).fetchFromGitHub (lib.importJSON ./netlify-cli.json)')"
> +src="$(nix-build --expr 'let pkgs = import ../../../.. {}; lib = import ../../../../lib; meta = (lib.importJSON ./netlify-cli.json); in pkgs.fetchFromGitHub {owner = meta.owner; repo = meta.repo; rev = meta.rev; sha256 = meta.sha256;}')"

okay, i'll change accordingly
