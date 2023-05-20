From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: fix darwin build
Date: Sat, 20 May 2023 21:15:04 +0000
Message-ID: <232996.rc1199661111@nixpkgs.nixlore.dev>
In-Reply-To: <232996.rc1199632831@nixpkgs.nixlore.dev>
References: <232996@nixpkgs.nixlore.dev> <232996.rc1199632831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232996#discussion_r1199661111
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgpool/default.nix b/pkgs/servers/sql/pgpool/default.nix
> @@ -34,6 +34,12 @@ stdenv.mkDerivation rec {
>      "sysconfdir=\${out}/etc"
>    ];
>  
> +  patches = lib.optionals (stdenv.isDarwin) [

It should work on Intel as well.
The patch is a noop for non-darwin, so technically we don't need the optional. I added it more as a comment for where the patch applies.
