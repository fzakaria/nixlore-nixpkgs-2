From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Tue, 15 Feb 2022 23:04:44 +0000
Message-ID: <158586.rc807392014@nixpkgs.nixlore.dev>
In-Reply-To: <158586.rc801523103@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.rc801523103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r807392014
X-GitHub-Login: SuperSandro2000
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

I believe you that it runs fine for you but for CI systems and if many people share one IP this can become a problem.

It is purely optional and doesn't have side effects when the token is not available.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/fluxcd/update.sh#L8

```suggestion
TARGET_VERSION_REMOTE=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/snipe/snipe-it/releases/latest | jq -r ".tag_name")
```
