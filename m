From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 19:26:07 +0000
Message-ID: <189539.rc963100746@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc963093181@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc963093181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963100746
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +          echo
> +
> +          exit 1
> +        fi
> +
> +        fetch-npm-deps package-lock.json $out
> +
> +        cp package-lock.json $out

I copy it afterwards to facilitate cache invalidation when installing the dependencies (that's the file I diff with the source's copy).
