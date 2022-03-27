From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 15:46:00 +0000
Message-ID: <164982.rc835926458@nixpkgs.nixlore.dev>
In-Reply-To: <164982.rc835881378@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.rc835881378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r835926458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/alan/default.nix b/pkgs/development/compilers/alan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    make package
> +    # The release tarball isn't split up into subdirectories
> +    tar -xf alan*.tgz --strip-components=1 -C $share
> +    mv $share/*.alan $examples
> +    chmod a-x $examples/*.alan
> +    mv $share/{alan,arun} $bin
> +    # a2a3 isn't included in the release tarball
> +    cp bin/a2a3 $bin

> using the longer paths makes it hard to read.

Those paths are really short. No need to hide things behind additional variables.
