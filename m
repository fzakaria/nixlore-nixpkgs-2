From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Sun, 03 Apr 2022 15:06:47 +0000
Message-ID: <162385.rc841235954@nixpkgs.nixlore.dev>
In-Reply-To: <162385.patch.f12b9ea461c3@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.patch.f12b9ea461c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r841235954
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -34,12 +34,18 @@ stdenv.mkDerivation ({
>      runHook postInstall
>    '';
>  
> -} // (builtins.removeAttrs args [ "minimalOCamlVersion" "duneVersion" ]) // {
> +  strictDeps = true;

given the feature freeze https://github.com/NixOS/nixpkgs/issues/167025 I think this should be separated to a PR after branch off.
