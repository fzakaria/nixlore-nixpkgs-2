From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: refactor
Date: Wed, 11 Oct 2023 22:53:05 +0000
Message-ID: <257263.rc1355858746@nixpkgs.nixlore.dev>
In-Reply-To: <257263.patch.a5fec4d1c5d9@nixpkgs.nixlore.dev>
References: <257263@nixpkgs.nixlore.dev> <257263.patch.a5fec4d1c5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257263#discussion_r1355858746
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

Wait is this all that is needed to make lerna "work" here?
