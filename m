From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taplo: init
Date: Thu, 29 Jul 2021 14:35:36 +0000
Message-ID: <131909.rc679210954@nixpkgs.nixlore.dev>
In-Reply-To: <131909.rc678995093@nixpkgs.nixlore.dev>
References: <131909@nixpkgs.nixlore.dev> <131909.rc678995093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131909#discussion_r679210954
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/taplo/cli.nix b/pkgs/development/tools/taplo/cli.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0hh9l83z7qymakyf7ka756gwxpzirgdhf6kpzh89bcmpdfz70005";
> +  };
> +
> +  cargoSha256 = "0bkpcnbrrfv07czs1gy8r9q1cp6fdfz2vmlfk9lsg3iapvyi5s1c";
> +
> +  nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
> +
> +  buildInputs = lib.optional stdenv.isLinux openssl;

It's not tested on darwin, but the dependency only require openssl on linux
https://github.com/seanmonstar/reqwest#requirements
