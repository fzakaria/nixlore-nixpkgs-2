From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Sun, 20 Nov 2022 16:31:08 +0000
Message-ID: <201937.rc1027317299@nixpkgs.nixlore.dev>
In-Reply-To: <201937.patch.2ff4e9ea8463@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev> <201937.patch.2ff4e9ea8463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#discussion_r1027317299
X-GitHub-Login: jtojnar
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

You can use `pkgs.lib` instead of a separate import. And `inherit (meta) owner repo rev sha256;`.
