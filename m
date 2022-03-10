From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-rust: fix build
Date: Thu, 10 Mar 2022 19:50:07 +0000
Message-ID: <163552.rc824099730@nixpkgs.nixlore.dev>
In-Reply-To: <163552.patch.74e8dc8ac926@nixpkgs.nixlore.dev>
References: <163552@nixpkgs.nixlore.dev> <163552.patch.74e8dc8ac926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163552#discussion_r824099730
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-rust/default.nix b/pkgs/tools/networking/shadowsocks-rust/default.nix
> @@ -15,7 +15,10 @@ rustPlatform.buildRustPackage rec {
>  
>    RUSTC_BOOTSTRAP = 1;
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices libiconv ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ]
> +    ++lib.optionals stdenv.isDarwin [ CoreServices libiconv ];

```suggestion
    ++ lib.optionals stdenv.isDarwin [ CoreServices libiconv ];
```
