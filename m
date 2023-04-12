From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: fix cross-compilation
Date: Wed, 12 Apr 2023 19:37:45 +0000
Message-ID: <224923.rc1164562649@nixpkgs.nixlore.dev>
In-Reply-To: <224923.rc1159555844@nixpkgs.nixlore.dev>
References: <224923@nixpkgs.nixlore.dev> <224923.rc1159555844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224923#discussion_r1164562649
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
> @@ -31,7 +32,9 @@ stdenv.mkDerivation rec {
>    patches = [ ./xmlcatalog_patch.patch ];
>  
>    preConfigure = ''
> -    ./autogen.sh
> +    substituteInPlace ./autogen.sh --replace pkg-config '$PKGCONFIG'

done
