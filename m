From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 10 Jan 2021 15:57:01 +0000
Message-ID: <92708.rc554586635@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r554586635
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,48 +1,39 @@
> [...]
> -        -e 's@ldconfig@echo not running ldconfig@' \
> -        -i Makefile.gnu Makefile.fip
> -  '';
> +  # Ensure that the bundled libraries are not used at all
> +  prePatch = "rm -rf Source/Lib* Source/OpenEXR Source/ZLib";
> +  patches = [ ./unbundle.diff ];
> +
> +  nativeBuildInputs = [ unzip pkgconfig ] ++ lib.optional stdenv.isDarwin darwin.cctools;

```suggestion
  nativeBuildInputs = [ pkgconfig ] ++ lib.optional stdenv.isDarwin darwin.cctools;
```

`unzip` is not needed if you use `fetchzip` or `fetchsvn` as those already produce directories. It would only be needed by `unpackPhase` to process a tarball that one gets from `fetchurl`.
