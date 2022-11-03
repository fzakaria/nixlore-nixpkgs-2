From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: fix build on aarch64-darwin
Date: Thu, 03 Nov 2022 09:26:27 +0000
Message-ID: <199283.rc1012663315@nixpkgs.nixlore.dev>
In-Reply-To: <199283.patch.3c6ec3933348@nixpkgs.nixlore.dev>
References: <199283@nixpkgs.nixlore.dev> <199283.patch.3c6ec3933348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199283#discussion_r1012663315
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ftp/bftpd/default.nix b/pkgs/servers/ftp/bftpd/default.nix
> @@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-lyHQYU4aXQ/muAyaigStqO/ULL393SOelagFmuKDqm8=";
>    };
>  
> +  postPatch = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) ''
> +    sed -i 's/#ifdef HAVE_UTMP_H/#if 0/g' login.*

I'd prefer stdenv functions like `substituteInPlace` here. Perhaps even a patch.
