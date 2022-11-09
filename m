From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: 2.0.4 -> 3.0.1
Date: Wed, 09 Nov 2022 22:25:21 +0000
Message-ID: <199894.rc1018472017@nixpkgs.nixlore.dev>
In-Reply-To: <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev> <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894#discussion_r1018472017
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -43,24 +50,20 @@ stdenv.mkDerivation rec {
> [...]
>    ;
> -  nativeBuildInputs = [ cmake gtest ] ++ lib.optional nvidia addOpenGLRunpath;
> -  buildInputs = with lib; [ ncurses ]
> -    ++ optional nvidia cudatoolkit
> -    ++ optional amd libdrm
> -  ;
> +
> +  doCheck = true;

Looks like a +9/-7 line diff with the only functional change being adding `udev` to buildInputs? IMHO, it's generally a good idea have functional changes and style changes in separate commits.
