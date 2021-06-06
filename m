From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 06 Jun 2021 16:21:49 +0000
Message-ID: <123287.rc646155038@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643105584@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643105584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r646155038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +    chmod --recursive 777 openal/
> +    popd
> +
> +    # Generate manpages
> +    pushd $sourceRoot/doc/
> +    mkdir mantmp
> +    ruby docgen.rb mangen
> +    popd

Then it belongs into preBuild. unpack should not compile anything.
