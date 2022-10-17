From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: fix darwin build
Date: Mon, 17 Oct 2022 11:30:55 +0000
Message-ID: <196396.rc996946354@nixpkgs.nixlore.dev>
In-Reply-To: <196396.patch.0149ddf7a098@nixpkgs.nixlore.dev>
References: <196396@nixpkgs.nixlore.dev> <196396.patch.0149ddf7a098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196396#discussion_r996946354
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -47,6 +48,8 @@ stdenv.mkDerivation {
>      pythonPackages.setuptools
>      pythonPackages.pip
>      pythonPackages.wheel
> +  ] ++ lib.optionals stdenv.cc.isClang [

I see that e.g. `igraph` is already using this pattern, but I'm wondering: is there a way to ensure that `stdenv` and `llvmPackages` are synchronized? Basically, to ensure that `stdenv = llvmPackages.stdenv`
