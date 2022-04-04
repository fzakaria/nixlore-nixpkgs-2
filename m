From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Mon, 04 Apr 2022 06:18:15 +0000
Message-ID: <162385.rc841396329@nixpkgs.nixlore.dev>
In-Reply-To: <162385.rc841235954@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.rc841235954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r841396329
X-GitHub-Login: ulrikstrid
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

Actually, I would be more concerned about the first commit that adds `checkInputs` to `buildInputs` if `doCheck` is true :thinking:
Since this PR already makes sure all the current packages work with `strictDeps = true` it should be fine to merge it this anyway?
