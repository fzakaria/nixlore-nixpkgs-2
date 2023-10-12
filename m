From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: refactor
Date: Thu, 12 Oct 2023 17:58:02 +0000
Message-ID: <257263.rc1357197702@nixpkgs.nixlore.dev>
In-Reply-To: <257263.rc1355858746@nixpkgs.nixlore.dev>
References: <257263@nixpkgs.nixlore.dev> <257263.rc1355858746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257263#discussion_r1357197702
X-GitHub-Login: lilyinstarlight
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

I wonder where that happens. If you really got lerna to work with `buildNpmPackage`, though, with such a minor change, then it bodes well for other packages to be able to do the same without too much effort (I'd mentally written lerna off as a would-be-nice-to-have-in-the-future-but-not-priority thing due to pains with it before)
