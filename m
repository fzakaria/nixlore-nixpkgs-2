From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 30 Jun 2021 13:21:19 +0000
Message-ID: <128749.rc661467143@nixpkgs.nixlore.dev>
In-Reply-To: <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r661467143
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  buildPhase = ''
> +    if [[ ! -f package.json ]]; then
> +        echo
> +        echo "ERROR: The package.json file doesn't exist"
> +        echo
> +        exit 1
> +    fi
> +    if [[ ! -f package-lock.json ]]; then

I think npm also supports yarn.lock as well: https://blog.npmjs.org/post/621733939456933888/npm-v7-series-why-keep-package-lockjson.html
