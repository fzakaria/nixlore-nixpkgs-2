From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PerlTidy: use shortenPerlShebang on darwin
Date: Tue, 16 Feb 2021 07:02:57 +0000
Message-ID: <113227.rc576588806@nixpkgs.nixlore.dev>
In-Reply-To: <113227.patch.8cb0cd4a2fdc@nixpkgs.nixlore.dev>
References: <113227@nixpkgs.nixlore.dev> <113227.patch.8cb0cd4a2fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113227#discussion_r576588806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16630,6 +16630,10 @@ let
>        description = "Indent and reformat perl scripts";
>        license = lib.licenses.gpl2Plus;
>      };
> +    nativeBuildInputs = lib.optional stdenv.isDarwin shortenPerlShebang;
> +    postInstall = lib.optionalString stdenv.isDarwin ''
> +      shortenPerlShebang $out/bin/perltidy

Is there any harm to do this on all platforms? It would make it more straight forward.

nvm read the docs.
