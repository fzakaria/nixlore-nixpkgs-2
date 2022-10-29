From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Sat, 29 Oct 2022 17:12:57 +0000
Message-ID: <194544.rc1008732186@nixpkgs.nixlore.dev>
In-Reply-To: <194544.rc1001660343@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev> <194544.rc1001660343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#discussion_r1008732186
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -127,7 +141,7 @@ in stdenv.mkDerivation rec {
>      '';
>      license = licenses.agpl3Plus;
>      homepage = "https://joinpeertube.org/";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

I tried to build this for aarch64, but I believe it would require node.bcrypt.js 5.1.0 because bcrypt_lib-v5.1.0-napi-v3-linux-arm64-glibc.tar.gz exists, but there is no bcrypt_lib-v5.0.1-napi-v3-linux-arm64-glibc.tar.gz: https://github.com/kelektiv/node.bcrypt.js/releases . However, even the current version of peertube (4.3.0) requires node.bcrypt.js 5.0.1.
