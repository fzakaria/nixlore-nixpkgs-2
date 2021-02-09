From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: run pre/postConfigure hooks
Date: Tue, 09 Feb 2021 14:20:47 +0000
Message-ID: <112524.rc572922488@nixpkgs.nixlore.dev>
In-Reply-To: <112524.patch.798f9f2a5d67@nixpkgs.nixlore.dev>
References: <112524@nixpkgs.nixlore.dev> <112524.patch.798f9f2a5d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112524#discussion_r572922488
X-GitHub-Login: SuperSandro2000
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

Can we use configureFlags here instead?
