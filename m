From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: get rid of stdenv override, fix aarch64-darwin build
Date: Tue, 01 Mar 2022 10:02:53 +0000
Message-ID: <138424.rc816621123@nixpkgs.nixlore.dev>
In-Reply-To: <138424.patch.84e8bdba7983@nixpkgs.nixlore.dev>
References: <138424@nixpkgs.nixlore.dev> <138424.patch.84e8bdba7983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138424#discussion_r816621123
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
> @@ -27,13 +27,26 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ pkg-config autoconf automake ];
> +  nativeBuildInputs = [
> +    pkg-config autoconf automake
> +  ] ++ lib.optionals stdenv.isAarch64 [
> +    sigtool
> +  ];

Why only on aarch64?
