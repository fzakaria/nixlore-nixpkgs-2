From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merkaartor: build with cmake
Date: Fri, 06 Oct 2023 19:23:12 +0000
Message-ID: <259434.rc1349231772@nixpkgs.nixlore.dev>
In-Reply-To: <259434.patch.8d7e66f64693@nixpkgs.nixlore.dev>
References: <259434@nixpkgs.nixlore.dev> <259434.patch.8d7e66f64693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259434#discussion_r1349231772
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/merkaartor/default.nix b/pkgs/applications/misc/merkaartor/default.nix
> @@ -34,29 +35,26 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postInstall = lib.optionalString stdenv.isDarwin ''
> -    mkdir -p $out/Applications
> -    mv binaries/bin/merkaartor.app $out/Applications
> -    mv binaries/bin/plugins $out/Applications/merkaartor.app/Contents
> +    mkdir -p $out/{Applications,bin}
> +    mv $out/merkaartor.app $out/Applications
> +    makeWrapper $out/{Applications/merkaartor.app/Contents/MacOS,bin}/merkaartor

Consider adding `meta.mainProgram = "merkaartor";`
