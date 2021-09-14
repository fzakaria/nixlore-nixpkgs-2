From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Tue, 14 Sep 2021 03:56:08 +0000
Message-ID: <128749.rc707889098@nixpkgs.nixlore.dev>
In-Reply-To: <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r707889098
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    # Scripts may result in non-deterministic behavior.
> +    # Some packages (e.g., Puppeteer) use postinstall scripts to download extra data.
> +    if [[ -z $runScripts ]]; then
> +        NPM_FLAGS+=" --ignore-scripts"
> +    fi
> +
> +    # Whether to install dev dependencies
> +    if [[ -n $production ]]; then

What I know about bash is that the `-n` checks if a variable is non empty.
What is a little confusing to me is that production is either true or false, but it's never empty.
Perhaps this is a behavior of a mkDerivation that will convert variable it inherits as empty if they are false. It seems a littlle unintuitive to me. I just want to confirm here that this is the case.
