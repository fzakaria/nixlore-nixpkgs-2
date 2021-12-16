From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Staging cleanup
Date: Thu, 16 Dec 2021 05:32:21 +0000
Message-ID: <145405.rc770235849@nixpkgs.nixlore.dev>
In-Reply-To: <145405.patch.a1313a0be12f@nixpkgs.nixlore.dev>
References: <145405@nixpkgs.nixlore.dev> <145405.patch.a1313a0be12f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145405#discussion_r770235849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
> @@ -21,7 +24,7 @@ let self = stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ m4 ];
>  
> -  patches = if stdenv.isDarwin then [ ./need-size-t.patch ] else null;
> +  patches = lib.optional stdenv.isDarwin [ ./need-size-t.patch ];

Should be `lib.optionals`.
