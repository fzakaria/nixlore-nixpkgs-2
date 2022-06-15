From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qremotecontrol-server: 2.4.1 -> unstable-2014-11-05, use Qt5
Date: Wed, 15 Jun 2022 08:31:20 +0000
Message-ID: <177662.rc897692512@nixpkgs.nixlore.dev>
In-Reply-To: <177662.rc897073236@nixpkgs.nixlore.dev>
References: <177662@nixpkgs.nixlore.dev> <177662.rc897073236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177662#discussion_r897692512
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/qremotecontrol-server/default.nix b/pkgs/servers/misc/qremotecontrol-server/default.nix
> @@ -1,21 +1,35 @@
> [...]
> +    rev = "8f1c55eac10ac8af974c3c20157d90ef57f7308a";
> +    sha256 = "sha256-AfFScec5/emG/f+yc5Zn37USIEWzGP/sBifE6Kx8d0E=";
>    };
>  
> -  nativeBuildInputs = [ qmake4Hook ];
> -  buildInputs = [ qt4 xorg.libXtst ];
> +  patches = [
> +    ./0001-Another-Qt5-fix.patch

You might as well give this path a meaningful name like `./0001-fix-qt5-build-include-QDataStream.patch`.
