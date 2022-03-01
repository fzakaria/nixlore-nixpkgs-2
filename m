From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: get rid of stdenv override, fix aarch64-darwin build
Date: Tue, 01 Mar 2022 10:12:12 +0000
Message-ID: <138424.rc816628437@nixpkgs.nixlore.dev>
In-Reply-To: <138424.rc816621123@nixpkgs.nixlore.dev>
References: <138424@nixpkgs.nixlore.dev> <138424.rc816621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138424#discussion_r816628437
X-GitHub-Login: mikroskeem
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

IIRC emacs build system does not invoke sigtool on x86_64-darwin at all, so I didn't find it necessary to declare it as a dependency for it. Doesn't hurt to remove conditional, I just go by declaring bare minimum required to build & run the thing successfully.
