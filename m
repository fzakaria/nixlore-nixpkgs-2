From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: Add support for darwin platforms
Date: Fri, 12 Nov 2021 10:02:24 +0000
Message-ID: <145552.rc748123058@nixpkgs.nixlore.dev>
In-Reply-To: <145552.patch.4d25878cd2dd@nixpkgs.nixlore.dev>
References: <145552@nixpkgs.nixlore.dev> <145552.patch.4d25878cd2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145552#discussion_r748123058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libewf/default.nix b/pkgs/development/libraries/libewf/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ zlib openssl libuuid ];
> +  buildInputs = [ zlib openssl libuuid ] ++ lib.optionals stdenv.isDarwin [ bzip2 ];

```suggestion
  buildInputs = [ zlib openssl libuuid ]
    ++ lib.optionals stdenv.isDarwin [ bzip2 ];
```
