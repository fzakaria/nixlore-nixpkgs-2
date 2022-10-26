From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Wed, 26 Oct 2022 19:53:23 +0000
Message-ID: <191966.rc1006126831@nixpkgs.nixlore.dev>
In-Reply-To: <191966.rc1006120677@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.rc1006120677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1006126831
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix b/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
> @@ -2,16 +2,26 @@
> [...]
> +    ${isabelle}/bin/isabelle components -u $(pwd)
> +    ${isabelle}/bin/isabelle scala_build
> +  '';
> +
> +  installPhase = ''
> +    dir=$out/Isabelle${isabelle.version}/contrib/${pname}-${version}
> +    mkdir -p $dir
> +    cp -r * $dir/

Yes, otherwise the Symlinkjoin for the plugins won't put them in the right spot
