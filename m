From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Sun, 30 Oct 2022 21:31:45 +0000
Message-ID: <191966.rc1008929554@nixpkgs.nixlore.dev>
In-Reply-To: <191966.patch.fa28ed48582c@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.patch.fa28ed48582c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1008929554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix b/pkgs/applications/science/logic/isabelle/components/isabelle-linter.nix
> @@ -2,16 +2,28 @@
> [...]
>  
> -  installPhase = import ./mkBuild.nix { inherit isabelle; path = "${pname}-${version}"; };
> +  nativeBuildInputs = [ isabelle ];
> +
> +  buildPhase = ''
> +    export HOME=$TMP
> +    ${isabelle}/bin/isabelle components -u $(pwd)
> +    ${isabelle}/bin/isabelle scala_build

```suggestion
    isabelle components -u $(pwd)
    isabelle scala_build
```
