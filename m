From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: init at version 0.2.0-840e020
Date: Sat, 23 May 2020 07:17:49 +0000
Message-ID: <88645.rc429522319@nixpkgs.nixlore.dev>
In-Reply-To: <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
References: <88645@nixpkgs.nixlore.dev> <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88645#discussion_r429522319
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +# Uses scheme to bootstrap the build of idris2
> +stdenv.mkDerivation {
> +  name = "idris2";
> +  version = "0.2.0-840e020";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ clang chez ];

If chez is used at build time it needs to be in `nativeBuildInputs`. Same thing for `clang`. I am not sure if you also need their runtime libraries. You can check by set `strictDeps`.
