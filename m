From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 30 Jun 2021 22:52:32 +0000
Message-ID: <128749.rc661860790@nixpkgs.nixlore.dev>
In-Reply-To: <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r661860790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    # Scripts may result in non-deterministic behavior.
> +    # Some packages (e.g., Puppeteer) use postinstall scripts to download extra data.
> +    if [[ -z $runScripts ]]; then
> +        NPM_FLAGS+=" --ignore-scripts"
> +    fi
> +
> +    # Whether to install dev dependencies
> +    if [[ ! -z $production ]]; then

```suggestion
    if [[ -n $production ]]; then
```
