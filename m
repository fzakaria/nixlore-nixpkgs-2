From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minissdpd: fix build
Date: Sat, 13 May 2023 05:45:01 +0000
Message-ID: <231583.rc1192925477@nixpkgs.nixlore.dev>
In-Reply-To: <231583.patch.52f3be635d95@nixpkgs.nixlore.dev>
References: <231583@nixpkgs.nixlore.dev> <231583.patch.52f3be635d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231583#discussion_r1192925477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/minissdpd/default.nix b/pkgs/tools/networking/minissdpd/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libnfnetlink ];
>  
> -  installFlags = [ "PREFIX=$(out)" "INSTALLPREFIX=$(out)" ];
> +  installFlags = [ "DESTDIR=$(out)" "INSTALLPREFIX=''" ];

See https://github.com/NixOS/nixpkgs/issues/65718
