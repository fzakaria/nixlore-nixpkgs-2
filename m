From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Wed, 09 Feb 2022 11:03:23 +0000
Message-ID: <158586.rc802542380@nixpkgs.nixlore.dev>
In-Reply-To: <158586.rc801523103@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.rc801523103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r802542380
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/update.sh b/pkgs/servers/web-apps/snipe-it/update.sh
> @@ -0,0 +1,50 @@
> [...]
> +# check if composer2nix is installed
> +if ! command -v composer2nix &> /dev/null; then
> +  echo "Please install composer2nix (https://github.com/svanderburg/composer2nix) to run this script."
> +  exit 1
> +fi
> +
> +CURRENT_VERSION=$(nix eval --raw '(with import ../../../.. {}; snipe-it.version)')
> +TARGET_VERSION_REMOTE=$(curl https://api.github.com/repos/snipe/snipe-it/releases/latest | jq -r ".tag_name")

Do we really need that? It works fine this way for me and if you run it on your local machine, you shouldn't run into any rate limits.
