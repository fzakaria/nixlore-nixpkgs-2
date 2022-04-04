From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Mon, 04 Apr 2022 19:34:04 +0000
Message-ID: <162385.rc842075232@nixpkgs.nixlore.dev>
In-Reply-To: <162385.rc841235954@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.rc841235954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r842075232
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

Oh I had not seen that... I'm not a fan of this kind of workaround honestly.
