From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql12Packages.repmgr: fix build
Date: Tue, 29 Aug 2023 23:30:41 +0000
Message-ID: <252201.rc1309448377@nixpkgs.nixlore.dev>
In-Reply-To: <252201.patch.c624b345cca5@nixpkgs.nixlore.dev>
References: <252201@nixpkgs.nixlore.dev> <252201.patch.c624b345cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252201#discussion_r1309448377
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
> @@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ flex ];
>  
> -  buildInputs = [ postgresql openssl zlib readline curl json_c ];
> +  buildInputs = [ postgresql openssl zlib readline curl json_c libxcrypt ];

```suggestion
  buildInputs = [ postgresql openssl zlib readline curl json_c ]
    ++ lib.optionals (stdenv.isLinux && lib.versionOlder postgresql.version "13") [ libxcrypt ];
```
