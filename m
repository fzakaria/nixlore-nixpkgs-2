From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Fri, 07 Jul 2023 08:19:48 +0000
Message-ID: <205407.rc1255439151@nixpkgs.nixlore.dev>
In-Reply-To: <205407.rc1086899527@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.rc1086899527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1255439151
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,lib,share/doc/${pname}}
> +    cp -r bin lib $out
> +    cp -r doc/* README.* LICENSE* $out/share/doc/${pname}
> +  '' + lib.optionalString withExamples ''
> +    cp -Tr example $out/share/doc/${pname}/example
> +  '';

Add `"doc"` to `outputs`, remove `withExamples`, use `$doc/share/doc` instead of `$out/share/doc`
