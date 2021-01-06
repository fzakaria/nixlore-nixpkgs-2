From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slither-analyzer: 0.6.14 -> 0.7.0
Date: Wed, 06 Jan 2021 22:19:31 +0000
Message-ID: <108610.rc552993035@nixpkgs.nixlore.dev>
In-Reply-To: <108610.patch.52f4e5127bc2@nixpkgs.nixlore.dev>
References: <108610@nixpkgs.nixlore.dev> <108610.patch.52f4e5127bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108610#discussion_r552993035
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -13,13 +13,13 @@ buildPythonPackage rec {
> [...]
>    nativeBuildInputs = [ makeWrapper ];
>    propagatedBuildInputs = [ crytic-compile prettytable setuptools ];
>  
> -  postFixup = ''
> +  postFixup = lib.optionalString withSolc ''
>      wrapProgram $out/bin/slither \
>        --prefix PATH : "${lib.makeBinPath [ solc ]}"
>    '';

does this application shell out to the application?

If it doesn, then you need to patch the source for it to work correctly as a python module.
