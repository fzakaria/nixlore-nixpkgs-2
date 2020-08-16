From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/3dslicer binary
Date: Sun, 16 Aug 2020 02:24:53 +0000
Message-ID: <95514.rc471055374@nixpkgs.nixlore.dev>
In-Reply-To: <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev> <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514#discussion_r471055374
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/3dslicer-binary/default.nix b/pkgs/applications/misc/3dslicer-binary/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    platforms = [ "x86_64-linux" ];
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv * $out
> +    echo interpreter is $(cat $NIX_CC/nix-support/dynamic-linker)
> +  '';

meta is usually last
```suggestion
  installPhase = ''
    mkdir -p $out
    mv * $out
    echo interpreter is $(cat $NIX_CC/nix-support/dynamic-linker)
  '';
  
  meta = with stdenv.lib; {
    description = "";
    license = licenses.bsd3; # like.
    # https://github.com/Slicer/Slicer/blob/master/License.txt
    # The 3D Slicer license below is a BSD style license, with extensions
    # to cover contributions and other issues specific to 3D Slicer.
    maintainers = [ ];
    platforms = [ "x86_64-linux" ];
  };
```
