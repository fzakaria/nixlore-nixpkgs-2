From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Tue, 26 Oct 2021 13:30:48 +0000
Message-ID: <142602.rc736542742@nixpkgs.nixlore.dev>
In-Reply-To: <142602.rc735379741@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.rc735379741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r736542742
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -58,11 +58,12 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ pkg-config autoconf ];
> +  nativeBuildInputs = [ pkg-config autoconf ]
> +    ++ lib.optional cupsSupport cups;
>    buildInputs =
>      [ zlib expat openssl

wont do unrelated formatting in this pr
