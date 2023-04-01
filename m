From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: 2.7 -> 3.1
Date: Sat, 01 Apr 2023 05:09:17 +0000
Message-ID: <216816.rc1155058652@nixpkgs.nixlore.dev>
In-Reply-To: <216816.rc1154959443@nixpkgs.nixlore.dev>
References: <216816@nixpkgs.nixlore.dev> <216816.rc1154959443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216816#discussion_r1155058652
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/p2pool/default.nix b/pkgs/applications/misc/p2pool/default.nix
> @@ -19,20 +19,22 @@ let
> [...]
>      fetchSubmodules = true;
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>    buildInputs = [ libuv zeromq libsodium gss hwloc openssl curl ]
>      ++ lib.optionals stdenv.isDarwin [ Foundation ];
>  
> +  cmakeFlags = ["-DWITH_LTO=OFF"];

I don't reckon so. The comment above was referring to a `.patch` file which was removed in the force-push from https://github.com/NixOS/nixpkgs/commit/7e3decb417147f4a1d995bd15e375dd04ca0ca3c to https://github.com/NixOS/nixpkgs/commit/d86c897423d8a5416d5a02b66468407edf36cf9e.
