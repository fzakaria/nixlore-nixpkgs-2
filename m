From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] potreeconverter: init at unstable-2022-08-04
Date: Fri, 02 Sep 2022 10:16:44 +0000
Message-ID: <189305.rc961525457@nixpkgs.nixlore.dev>
In-Reply-To: <189305.rc960998487@nixpkgs.nixlore.dev>
References: <189305@nixpkgs.nixlore.dev> <189305.rc960998487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189305#discussion_r961525457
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

One of the primary purposes of the `/nix/store` is that we don't need to care about permissions anymore. By putting it in `/bin`, I thought it was already marked as executable. What is the benefit of using `install -Dm755`? I thought permission bits other than 'execute' don't mean anything, as all the Nix store knows about is `execute`. Even if you set it to `755` or `655`, Nix will normalise it to either `0555` or `0444` according to the thesis.

See section `5.2 The Nix store` of https://edolstra.github.io/pubs/phd-thesis.pdf.

> Also note that we do not keep any meta-information about files other than the executable bit

And on page 112

> The permission on each file is set to octal 0444 or 0555, meaning that the file
is readable by everyone and writable by nobody, but possibly has execute per-
mission. Removing write permission prevents the path from being accidentally
modified when it is used as an input to other derivations.
