From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: set meta.mainProgram and reduce size of built derivation
Date: Sat, 23 Sep 2023 11:42:05 +0000
Message-ID: <256276.rc1334974458@nixpkgs.nixlore.dev>
In-Reply-To: <256276.patch.2f0a232bf540@nixpkgs.nixlore.dev>
References: <256276@nixpkgs.nixlore.dev> <256276.patch.2f0a232bf540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256276#discussion_r1334974458
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -49,6 +53,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.bluej.org/";
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
>      license = licenses.gpl2ClasspathPlus;
> +    mainProgram = pname;

this is technically not necessary, eg `nix run` works without this change
is there a general consensus on how to deal with changes to mainProgram like this ?
