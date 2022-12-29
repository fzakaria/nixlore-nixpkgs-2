From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.6.0
Date: Thu, 29 Dec 2022 17:43:30 +0000
Message-ID: <208157.rc1059078444@nixpkgs.nixlore.dev>
In-Reply-To: <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
References: <208157@nixpkgs.nixlore.dev> <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208157#discussion_r1059078444
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -29,18 +30,32 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      python3
> -  ];
> +    gtk4
> +  ] ++ (with python3.pkgs; [
> +    pygobject3
> +    wrapPython

`wrapPython` code is executed at build time so it should go to `nativeBuildInputs`.
