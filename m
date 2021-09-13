From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Mon, 13 Sep 2021 10:28:39 +0000
Message-ID: <128749.rc707205640@nixpkgs.nixlore.dev>
In-Reply-To: <128749.rc707193414@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.rc707193414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r707205640
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +        echo
> +        echo "package-lock.json is required to make sure the node_modules"
> +        echo "set we download never changes."
> +        exit 1
> +    fi
> +
> +    export SOURCE_DATE_EPOCH=1
> +    export npm_config_cache=/tmp

In the darwin sandbox you can't use `/tmp` iirc. `mktemp` uses the right tmp from the environment variables and creates a unique directory, which may prevent a surprise one day.
