From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Wed, 25 Jan 2023 16:51:44 +0000
Message-ID: <205407.rc1086899527@nixpkgs.nixlore.dev>
In-Reply-To: <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1086899527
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

Since `withExamples` does not affect the actual build, I think this would be better suited for a [split-output derivation](https://nixos.org/manual/nixpkgs/unstable/#sec-multiple-outputs-). Unless there's a good reason to have the examples separate from the rest of the doc, I'd just make a `doc` output with all of `/share/doc`.
