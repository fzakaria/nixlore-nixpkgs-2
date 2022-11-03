From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix build on aarch64-darwin
Date: Thu, 03 Nov 2022 11:23:59 +0000
Message-ID: <199269.rc1012776205@nixpkgs.nixlore.dev>
In-Reply-To: <199269.rc1012684489@nixpkgs.nixlore.dev>
References: <199269@nixpkgs.nixlore.dev> <199269.rc1012684489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199269#discussion_r1012776205
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bacula/default.nix b/pkgs/tools/backup/bacula/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-AZWgi81PV4rkqc4Nkff4ZzHGNNVrgQU0ci1yGyqe7Lc=";
>    };
>  
> +  postPatch = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +    substituteInPlace configure \
> +      --replace "10.*)" "*)"

Added comment.
