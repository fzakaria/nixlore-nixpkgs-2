From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: fix darwin build
Date: Mon, 17 May 2021 10:15:26 +0000
Message-ID: <123337.rc633407227@nixpkgs.nixlore.dev>
In-Reply-To: <123337.patch.9d5003c49520@nixpkgs.nixlore.dev>
References: <123337@nixpkgs.nixlore.dev> <123337.patch.9d5003c49520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123337#discussion_r633407227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    version = "2.2.1";
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ postgresql openssl ];
> +  buildInputs = [ postgresql openssl libkrb5 ];

```suggestion
  buildInputs = [ postgresql openssl ] ++ lib.optional stdenv.isDarwin libkrb5;
```
