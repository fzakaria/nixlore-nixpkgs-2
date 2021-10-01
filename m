From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.twt: fix build
Date: Fri, 01 Oct 2021 18:31:01 +0000
Message-ID: <139799.rc720460749@nixpkgs.nixlore.dev>
In-Reply-To: <139799.patch.c799051c0cbb@nixpkgs.nixlore.dev>
References: <139799@nixpkgs.nixlore.dev> <139799.patch.c799051c0cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139799#discussion_r720460749
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/twt/default.nix b/pkgs/development/ocaml-modules/twt/default.nix
> @@ -10,10 +10,9 @@ stdenv.mkDerivation {
>  
>    buildInputs = [ ocaml findlib ];
>  
> -  createFindlibDestdir = true;
> -
> -  configurePhase = ''

I think we just need to `runHooks preConfigure` here and it should fix it.

This was broken by https://github.com/NixOS/nixpkgs/commit/a3ab43d3a45338f845a0f8a12ed34e84c8b79dae
