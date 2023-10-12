From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: refactor
Date: Thu, 12 Oct 2023 14:43:29 +0000
Message-ID: <257263.rc1356936824@nixpkgs.nixlore.dev>
In-Reply-To: <257263.rc1355858746@nixpkgs.nixlore.dev>
References: <257263@nixpkgs.nixlore.dev> <257263.rc1355858746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257263#discussion_r1356936824
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mongosh/default.nix b/pkgs/development/tools/mongosh/default.nix
> @@ -1,37 +1,78 @@
> [...]
> -    ln -s ${./package-lock.json} package-lock.json
> +    if [ -x "$(command -v git)" ]; then
> +      export HOME="$(mktemp -d)"
> +      git config --global user.name "Nix Builder"
> +      git config --global user.email "nix-builder@nixos.org"
> +      git config --global init.defaultBranch "main"
> +      git init .
> +    fi

I'd also like to drop the constraint that the source must be a Git repo; I didn't manage to do that.
