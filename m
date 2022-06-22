From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Wed, 22 Jun 2022 23:39:06 +0000
Message-ID: <177538.rc904394261@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r904394261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -61,7 +64,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-nP/SrcaGUTFt8tL4oJ4XF7sdDC6jic/HIaAQnbmzWCY=";
>    };
>  
> -  outputs = [ "out" "dev" "devdoc" "man" "doc" ];
> +  outputs = [ "out" "dev" ]
> +    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" "man" "doc" ];

Are the man pages not cross buildable either?
