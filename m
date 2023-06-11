From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: generate "fixed-hashes.nix" from Nixpkgs attribute
Date: Sun, 11 Jun 2023 18:53:56 +0000
Message-ID: <223104.rc1225895044@nixpkgs.nixlore.dev>
In-Reply-To: <223104.patch.3e210b282fa4@nixpkgs.nixlore.dev>
References: <223104@nixpkgs.nixlore.dev> <223104.patch.3e210b282fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223104#discussion_r1225895044
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  uniqueByName = fods: catAttrs "fod" (genericClosure {
> +    startSet = map (fod: { key = fod.name; inherit fod; }) fods;
> +    operator = _: [ ];
> +  });
> +
> +  # ugly hack to extract combine from collection-latexextra, since it is masked by texlive.combine
> +  combine = lib.findFirst (p: (lib.head p.pkgs).pname == "combine") { pkgs = []; } (lib.head texlive.collection-latexextra.pkgs).tlDeps;

Issue already reported in #237227.
