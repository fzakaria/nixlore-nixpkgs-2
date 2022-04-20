From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.hacl-star-raw: fix aarch64-darwin
Date: Wed, 20 Apr 2022 07:53:06 +0000
Message-ID: <169404.rc853835220@nixpkgs.nixlore.dev>
In-Reply-To: <169404.patch.00f4ef01d4f4@nixpkgs.nixlore.dev>
References: <169404@nixpkgs.nixlore.dev> <169404.patch.00f4ef01d4f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169404#discussion_r853835220
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>  
>    minimalOCamlVersion = "4.08";
>  
> +  hardeningDisable = [ "strictoverflow" ];

It might be nice to add a comment to explain why this is here (e.g., what you wrote in the PR description).
