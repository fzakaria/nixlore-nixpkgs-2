From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 30 Jun 2021 17:51:12 +0000
Message-ID: <128749.rc661692698@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc661467143@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc661467143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r661692698
X-GitHub-Login: zhaofengli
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

It does with the normal `npm i` which will automatically generate a `package-lock.json` from `yarn.lock`, but not the deterministic `npm ci` we are using which refuses to perform any change to the lock files.
