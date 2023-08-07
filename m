From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: install with bundle binaries
Date: Mon, 07 Aug 2023 01:00:33 +0000
Message-ID: <247542.rc1285292682@nixpkgs.nixlore.dev>
In-Reply-To: <247542.patch.f484b49eeba3@nixpkgs.nixlore.dev>
References: <247542@nixpkgs.nixlore.dev> <247542.patch.f484b49eeba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247542#discussion_r1285292682
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jextract/default.nix b/pkgs/development/tools/java/jextract/default.nix
> @@ -49,9 +49,14 @@ stdenv.mkDerivation {
> [...]
>      gradle
> +    jdk20
>      makeWrapper
>    ];
>  
> +  buildInputs = [
> +    llvmPackages.libclang
> +  ];

Just drop this part (and the jdk20 in nativeBuildInputs) as the hook does not work?
