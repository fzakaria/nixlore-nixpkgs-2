From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Use derivation provided by idris2 project
Date: Fri, 07 Jan 2022 23:57:44 +0000
Message-ID: <153910.rc780591601@nixpkgs.nixlore.dev>
In-Reply-To: <153910.rc780590971@nixpkgs.nixlore.dev>
References: <153910@nixpkgs.nixlore.dev> <153910.rc780590971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153910#discussion_r780591601
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -1,96 +1,83 @@
> [...]
> -    # Move actual idris2 binary
> -    mv $out/bin/idris2_app/idris2.so $out/bin/idris2
> -
> -    # After moving the binary, there is nothing left in idris2_app that isn't
> -    # either contained in lib/ or is useless to us.
> -    rm $out/bin/idris2_app/*
> -    rmdir $out/bin/idris2_app
> +  idris2-derivation = callPackage "${idris2-src}/nix/package.nix" {

Perfect, that makes sense. Thanks for taking a look and explaining the reasoning.
