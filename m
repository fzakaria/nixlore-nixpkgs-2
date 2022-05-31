From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fpylll: unmark as broken on darwin
Date: Tue, 31 May 2022 23:16:13 +0000
Message-ID: <175625.rc886198769@nixpkgs.nixlore.dev>
In-Reply-To: <175625.patch.268d1c282681@nixpkgs.nixlore.dev>
References: <175625@nixpkgs.nixlore.dev> <175625.patch.268d1c282681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175625#discussion_r886198769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pari/default.nix b/pkgs/applications/science/math/pari/default.nix
> @@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "all" ];
>  
>    meta = with lib; {
> +    broken = stdenv.isDarwin && stdenv.isAarch64;

This should go after meta.platforms.
