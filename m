From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Wed, 02 Jun 2021 00:28:03 +0000
Message-ID: <123287.rc643569958@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643105224@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643105224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643569958
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +  src = srcs.arcan;
> +
> +  postUnpack = ''
> +    mkdir -p $sourceRoot/external/git/openal
> +    pushd $sourceRoot/external/git/
> +    cp --recursive --verbose ${srcs.openal}/* openal/
> +    chmod --recursive 777 openal/
> +    popd

Introduce bug, and make it more unclear.
