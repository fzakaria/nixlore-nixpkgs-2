From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: set meta.mainProgram and reduce size of built derivation
Date: Sat, 23 Sep 2023 11:46:23 +0000
Message-ID: <256276.rc1334975164@nixpkgs.nixlore.dev>
In-Reply-To: <256276.rc1334974458@nixpkgs.nixlore.dev>
References: <256276@nixpkgs.nixlore.dev> <256276.rc1334974458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256276#discussion_r1334975164
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -49,6 +53,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.bluej.org/";
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
>      license = licenses.gpl2ClasspathPlus;
> +    mainProgram = pname;

`lib.getExe` recently [deprecated the fallback of the binary name to the pname](https://github.com/NixOS/nixpkgs/blob/master/lib/meta.nix#L149). Because I was cleaning the (very similar) definition of greenfoot anyway, I made some similar changes here.
