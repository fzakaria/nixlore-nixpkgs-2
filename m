From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.3.4 -> 1.4.0
Date: Mon, 18 Sep 2023 10:45:53 +0000
Message-ID: <250809.rc1328542856@nixpkgs.nixlore.dev>
In-Reply-To: <250809.rc1320512289@nixpkgs.nixlore.dev>
References: <250809@nixpkgs.nixlore.dev> <250809.rc1320512289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250809#discussion_r1328542856
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pgrok/update.sh b/pkgs/tools/networking/pgrok/update.sh
> @@ -0,0 +1,58 @@
> [...]
> +# adapted from https://github.com/NixOS/nixpkgs/blob/f4ffbe5ecb8039816f2dae60526e0a47f65a2b4e/pkgs/servers/memos/update.sh
> +
> +set -euo pipefail
> +
> +TARGET_VERSION_REMOTE=$(curl -s https://api.github.com/repos/pgrok/pgrok/releases/latest | jq -r ".tag_name")
> +TARGET_VERSION=${TARGET_VERSION_REMOTE#v}
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$TARGET_VERSION" ]]; then

I don't think you can run update scripts like this?
When I run `nix-shell maintainers/scripts/update.nix --argstr package pgrok` it works fine.
I also don't see how that should be invalid bash syntax
