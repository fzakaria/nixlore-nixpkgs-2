From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Thu, 08 Jul 2021 15:05:40 +0000
Message-ID: <123287.rc666280916@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r666280916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +  src = srcs.arcan;
> +
> +  postUnpack = ''
> +    mkdir --parents $sourceRoot/external/git/openal
> +    pushd $sourceRoot/external/git/
> +    cp --recursive ${srcs.openal}/* openal/
> +    chmod --recursive 777 openal/

```suggestion
    mkdir -p $sourceRoot/external/git/openal
    pushd $sourceRoot/external/git/
    cp -r ${srcs.openal}/* openal/
    chmod -R 777 openal/
```
Please use something more restrictive than 777.
