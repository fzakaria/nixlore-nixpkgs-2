From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.3.4 -> 1.4.0
Date: Sun, 10 Sep 2023 17:49:02 +0000
Message-ID: <250809.rc1320836956@nixpkgs.nixlore.dev>
In-Reply-To: <250809.rc1320512289@nixpkgs.nixlore.dev>
References: <250809@nixpkgs.nixlore.dev> <250809.rc1320512289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250809#discussion_r1320836956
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

I don't set that by myself, the nixpkgs update script thingy sets that variable for me:
https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript-execution
