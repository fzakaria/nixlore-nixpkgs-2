From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Tue, 05 Jan 2021 13:50:48 +0000
Message-ID: <92708.rc551943181@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r551943181
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,37 +1,23 @@
> [...]
> -    sed -e s@/usr/@$out/@ \
> -        -e 's@-o root -g root@@' \
> -        -e 's@ldconfig@echo not running ldconfig@' \
> -        -i Makefile.gnu Makefile.fip
> -  '';
> +  # Ensure that the bundled libraries are not used at all
> +  prePatch = "rm -rf Source/Lib* Source/OpenEXR Source/ZLib";
> +  patches = ./unbundle.diff;

```suggestion
  patches = [ ./unbundle.diff ];
```
