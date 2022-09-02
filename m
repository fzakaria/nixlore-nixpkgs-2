From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] potreeconverter: init at unstable-2022-08-04
Date: Fri, 02 Sep 2022 11:05:58 +0000
Message-ID: <189305.rc961560562@nixpkgs.nixlore.dev>
In-Reply-To: <189305.rc960998487@nixpkgs.nixlore.dev>
References: <189305@nixpkgs.nixlore.dev> <189305.rc960998487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189305#discussion_r961560562
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/potreeconverter/default.nix b/pkgs/applications/graphics/potreeconverter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --replace "find_package(TBB REQUIRED)" ""
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    mv liblaszip.so $out/lib
> +    mv PotreeConverter $out/bin

@azahi For this case, using `mv` is much simpler to read. And using `install` doesn't remove the `.so` files, it makes copies. This causes the automatic patchelf to get confused, and create references to `/build`, so I would need to `rm -rf *` in postInstall. All in all, it seems simpler to use `mv`.
