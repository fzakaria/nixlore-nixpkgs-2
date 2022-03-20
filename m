From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 20 Mar 2022 06:16:42 +0000
Message-ID: <162745.rc830565258@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc830482495@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc830482495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r830565258
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pipebang/default.nix b/pkgs/development/ocaml-modules/pipebang/default.nix
> @@ -15,7 +15,7 @@ buildOcaml rec {
>  
>    strictDeps = true;
>  
> -  buildInputs = [ camlp4 ];
> +  propagatedBuildInputs = [ camlp4 ];

Should I just revert this and then create a separate PR dropping pipebang? I feel like I don't want to bundle it into this PR.
