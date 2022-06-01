From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: fix Python 3.10 module build
Date: Wed, 01 Jun 2022 04:36:36 +0000
Message-ID: <175665.rc886310830@nixpkgs.nixlore.dev>
In-Reply-To: <175665.rc886307946@nixpkgs.nixlore.dev>
References: <175665@nixpkgs.nixlore.dev> <175665.rc886307946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175665#discussion_r886310830
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
> +    broken = stdenv.isLinux && stdenv.isAarch64;

Sure. I don’t currently have access to an aarch64-linux machine, so I had no way of testing. I pushed a change that removes `broken` altogether.
