From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 01 Mar 2022 13:12:11 +0000
Message-ID: <160733.rc816754969@nixpkgs.nixlore.dev>
In-Reply-To: <160733.patch.0dcac2951ff1@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev> <160733.patch.0dcac2951ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#discussion_r816754969
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -362,7 +362,7 @@ self: super: {
>    separated = dontCheck super.separated;
>    shadowsocks = dontCheck super.shadowsocks;
>    shake-language-c = dontCheck super.shake-language-c;
> -  snap-core = dontCheck super.snap-core;
> +  snap-core = doJailbreak (dontCheck super.snap-core); # attoparsec bound is too strict. This has been fixed on master

this could potentially also resolved the issue we had with elm previously.
