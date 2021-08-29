From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: build html and plain text documentation
Date: Sun, 29 Aug 2021 01:14:39 +0000
Message-ID: <136042.rc697938610@nixpkgs.nixlore.dev>
In-Reply-To: <136042.patch.3dd0e7916637@nixpkgs.nixlore.dev>
References: <136042@nixpkgs.nixlore.dev> <136042.patch.3dd0e7916637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136042#discussion_r697938610
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/doc.nix b/pkgs/development/tools/misc/gnum4/doc.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, gnum4, texinfo4 }:
> +stdenv.mkDerivation {
> +  inherit (gnum4) src version;
> +  pname = "gnum4-doc";
> +  outputs = [ "out" "html" "txt" ];
> +  phases = [ "unpackPhase" "buildPhase" "installPhase" ];

Override `phases` is discouraged as it implicitly disables some less-known but useful phases. Attributes like `dontConfigure` are to be used instead.
