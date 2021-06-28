From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.semantics: init
Date: Mon, 28 Jun 2021 19:07:20 +0000
Message-ID: <127537.rc660045751@nixpkgs.nixlore.dev>
In-Reply-To: <127537.rc656791007@nixpkgs.nixlore.dev>
References: <127537@nixpkgs.nixlore.dev> <127537.rc656791007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127537#discussion_r660045751
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/semantics/default.nix b/pkgs/development/coq-modules/semantics/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    { case = "8.5"; out = "8.5.0"; }
> +  ] null;
> +
> +  mlPlugin = true;
> +  extraBuildInputs = (with coq.ocamlPackages; [ num ocamlbuild ]);
> +
> +  postPatch = ''
> +    substituteInPlace Makefile.coq.local --replace "-libs nums" "-use-ocamlfind -package num"

This suggestion still applies. If you want to include old versions (8.6 – 8.9).
