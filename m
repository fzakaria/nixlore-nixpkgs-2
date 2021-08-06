From: "orthros" <orthros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Fri, 06 Aug 2021 16:32:58 +0000
Message-ID: <132847.rc684363575@nixpkgs.nixlore.dev>
In-Reply-To: <132847.rc684015968@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.rc684015968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r684363575
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    cp -R * $out/
> +    chmod +x $out/jiri
> +  '';
> +
> +  unpackPhase = ''
> +    mkdir -p $out
> +    unzip -d $out $src
> +  '';

When I build it with the unpack phase commented out (i.e. letting things happen automatically), I get an error that apparently nothing is happening.
```
$ nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'                                                                                                                                      
these derivations will be built:
  /nix/store/i065l75n4nns339r23vbl8vjqw2xalfb-jiri-unstable-2021-06-15.drv
building '/nix/store/i065l75n4nns339r23vbl8vjqw2xalfb-jiri-unstable-2021-06-15.drv'...
unpacking sources
unpacking source archive /nix/store/blyvls9fd4ipjsp98p92qfixarqbwgvn-git_revision-fcdfde57a8309823f6899264dd9c009a2e6fb01e.zip
unpacker appears to have produced no directories
builder for '/nix/store/i065l75n4nns339r23vbl8vjqw2xalfb-jiri-unstable-2021-06-15.drv' failed with exit code 1
error: build of '/nix/store/i065l75n4nns339r23vbl8vjqw2xalfb-jiri-unstable-2021-06-15.drv' failed
```
Is there something I'm missing?
