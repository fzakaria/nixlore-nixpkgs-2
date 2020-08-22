From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: optional p11-kit
Date: Sat, 22 Aug 2020 20:36:53 +0000
Message-ID: <96021.rc475136177@nixpkgs.nixlore.dev>
In-Reply-To: <96021.patch.89a6045337d9@nixpkgs.nixlore.dev>
References: <96021@nixpkgs.nixlore.dev> <96021.patch.89a6045337d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96021#discussion_r475136177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -77,7 +83,8 @@ stdenv.mkDerivation {
>      ++ lib.optionals (isDarwin && !withSecurity) [ autoconf automake ]
>      ++ lib.optionals doCheck [ which nettools utillinux ];
>  
> -  propagatedBuildInputs = [ nettle ];
> +  propagatedBuildInputs = [ nettle 
> +    autoconf automake libtool ];

Why propagate these?
