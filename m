From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Mon, 17 May 2021 16:17:35 +0000
Message-ID: <122828.rc633673605@nixpkgs.nixlore.dev>
In-Reply-To: <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r633673605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/combined/default.nix b/pkgs/applications/science/misc/openmodelica/combined/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  paths = [omcompiler omsimulator omplot omparser omedit omlibrary omshell];
> +
> +  buildInputs = [gnumake makeWrapper];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/OMEdit \
> +      --prefix PATH : "${gnumake}/bin" \
> +      --prefix PATH : "${stdenv.cc}/bin" \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gnumake stdenv.cc ]} \
```
