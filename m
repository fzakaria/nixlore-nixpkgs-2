From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: 2.7 -> 3.1
Date: Fri, 31 Mar 2023 22:37:20 +0000
Message-ID: <216816.rc1154959443@nixpkgs.nixlore.dev>
In-Reply-To: <216816.patch.d86c897423d8@nixpkgs.nixlore.dev>
References: <216816@nixpkgs.nixlore.dev> <216816.patch.d86c897423d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216816#discussion_r1154959443
X-GitHub-Login: SuperSandro2000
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

Shouldn't this be removed?
