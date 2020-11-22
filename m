From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: unmark broken
Date: Sun, 22 Nov 2020 21:29:14 +0000
Message-ID: <104572.rc528407325@nixpkgs.nixlore.dev>
In-Reply-To: <104572.patch.fa9850e975db@nixpkgs.nixlore.dev>
References: <104572@nixpkgs.nixlore.dev> <104572.patch.fa9850e975db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104572#discussion_r528407325
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/yed/default.nix b/pkgs/applications/graphics/yed/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper unzip wrapGAppsHook ];
>    # For wrapGAppsHook setup hook
> -  buildInputs = [ jre.gtk3 ];
> +  buildInputs = if stdenv.isDarwin then [ gtk3 ] else [ jre.gtk3 ];

This will become an anti pattern if everyone would have used a `jre.gtk3` in apps like this. Could you please try and find out if it's possible to add a `passthru` to darwin's jre / jdk (relevant expressions)? I'd much prefer it over a `yEd` specific fix.
