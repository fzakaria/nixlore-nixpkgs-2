From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 09:53:28 +0000
Message-ID: <164982.rc835881378@nixpkgs.nixlore.dev>
In-Reply-To: <164982.patch.5d6f12dbcf73@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.patch.5d6f12dbcf73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r835881378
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

```suggestion
    mkdir -p $out/bin $out/share/alan/examples
    # Build the release tarball
    make package
    # The release tarball isn't split up into subdirectories
    tar -xf alan*.tgz --strip-components=1 -C $out/share/alan
    mv $share/*.alan $out/share/alan/examples
    chmod a-x $out/share/alan/examples/*.alan
    mv $out/share/alan/{alan,arun} $out/bin
    # a2a3 isn't included in the release tarball
    cp bin/a2a3 $out/bin
```
