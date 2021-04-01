From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:59:18 +0000
Message-ID: <118269.rc605880140@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.38f75792018c@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.38f75792018c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605880140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/darling-dmg/default.nix b/pkgs/tools/filesystems/darling-dmg/default.nix
> @@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ fuse openssl zlib bzip2 libxml2 icu lzfse ];
> +  buildInputs = [ fuse openssl zlib bzip2 libxml2 icu lzfse ]
> +    ++ lib.optional stdenv.isDarwin libiconv;

```suggestion
    ++ lib.optionals stdenv.isDarwin [ libiconv ];
```
