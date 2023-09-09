From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.3.4 -> 1.4.0
Date: Sat, 09 Sep 2023 08:10:58 +0000
Message-ID: <250809.rc1320512289@nixpkgs.nixlore.dev>
In-Reply-To: <250809.patch.2f57513f3af4@nixpkgs.nixlore.dev>
References: <250809@nixpkgs.nixlore.dev> <250809.patch.2f57513f3af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250809#discussion_r1320512289
X-GitHub-Login: Janik-Haag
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

you arent setting `$UPDATE_NIX_OLD_VERSION` so the script just fails here
