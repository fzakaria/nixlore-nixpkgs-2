From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sun, 03 Oct 2021 10:42:53 +0000
Message-ID: <140270.rc720808094@nixpkgs.nixlore.dev>
In-Reply-To: <140270.rc720743385@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev> <140270.rc720743385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#discussion_r720808094
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -66,9 +67,11 @@ in stdenvNoCC.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ perl curl gnumake git bison ];
> +  nativeBuildInputs = [ perl curl gnumake bison ];
>  
> -  buildInputs = [ gnat11 flex zlib ];
> +  buildInputs = [ flex gnat11 zlib ];
> +
> +  propagatedBuildInputs = [ git ncurses pkg-config python3Minimal ];

> Can we maybe use makeWrapper?

No, because as far as I can tell, these are not run-time dependencies of the code packaged here, but they are meant to be further tools that belong into the Coreboot toolchain.
