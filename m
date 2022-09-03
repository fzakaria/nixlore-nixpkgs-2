From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 18:23:28 +0000
Message-ID: <189539.rc962188750@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962184188@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962184188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962188750
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,80 @@
> [...]
> +    while IFS= read -r f; do
> +        cd "$f" || continue
> +
> +        echo "$f"
> +
> +        scripts=("preinstall" "install" "postinstall")
> +
> +        for script in "${scripts[@]}"; do

No, these are npm scripts -- they must be these exact names.
