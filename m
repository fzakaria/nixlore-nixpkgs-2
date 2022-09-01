From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] potreeconverter: init at unstable-2022-08-04
Date: Thu, 01 Sep 2022 18:53:18 +0000
Message-ID: <189305.rc960998487@nixpkgs.nixlore.dev>
In-Reply-To: <189305.patch.10429e4328f9@nixpkgs.nixlore.dev>
References: <189305@nixpkgs.nixlore.dev> <189305.patch.10429e4328f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189305#discussion_r960998487
X-GitHub-Login: azahi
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

This can be done with `install(2)`: `-Dm755` for executables and `-Dm644` for everything else. Also, please add `preInstall` and `postInstall` hooks.
