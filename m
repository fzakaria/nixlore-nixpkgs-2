From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: fix darwin build
Date: Sat, 20 May 2023 16:36:17 +0000
Message-ID: <232996.rc1199632831@nixpkgs.nixlore.dev>
In-Reply-To: <232996.patch.927acf9a8947@nixpkgs.nixlore.dev>
References: <232996@nixpkgs.nixlore.dev> <232996.patch.927acf9a8947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232996#discussion_r1199632831
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgpool/default.nix b/pkgs/servers/sql/pgpool/default.nix
> @@ -34,6 +34,12 @@ stdenv.mkDerivation rec {
>      "sysconfdir=\${out}/etc"
>    ];
>  
> +  patches = lib.optionals (stdenv.isDarwin) [

Do we need to guard it against Darwin, does it work for x86?
