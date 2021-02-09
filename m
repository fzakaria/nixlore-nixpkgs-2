From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: run pre/postConfigure hooks
Date: Tue, 09 Feb 2021 14:22:41 +0000
Message-ID: <112524.rc572923998@nixpkgs.nixlore.dev>
In-Reply-To: <112524.rc572922488@nixpkgs.nixlore.dev>
References: <112524@nixpkgs.nixlore.dev> <112524.rc572922488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112524#discussion_r572923998
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -15,10 +15,12 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
>    configurePhase = ''
> +    runHook preConfigure
>      ./configure PREFIX=''${!outputDev} \

No, `oconfigure` doesn't like the flags `mkDerivation` always sets which is why used a manual `configurePhase` in the first place.
