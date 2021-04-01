From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 19:03:02 +0000
Message-ID: <118269.rc605882140@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.e4186b5e83d5@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.e4186b5e83d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605882140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/afflib/default.nix b/pkgs/development/libraries/afflib/default.nix
> @@ -15,7 +15,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ zlib curl expat openssl python3 ]
> -    ++ lib.optionals stdenv.isLinux [ fuse ];
> +    ++ lib.optionals (with stdenv; isLinux || isDarwin) [ fuse ]
> +    ++ lib.optional stdenv.isDarwin libiconv;

```suggestion
    ++ lib.optionals stdenv.isDarwin [ libiconv ];
```
