From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oha: init at 0.4.6
Date: Thu, 09 Sep 2021 14:22:24 +0000
Message-ID: <137183.rc705390159@nixpkgs.nixlore.dev>
In-Reply-To: <137183.patch.7c147222011f@nixpkgs.nixlore.dev>
References: <137183@nixpkgs.nixlore.dev> <137183.patch.7c147222011f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137183#discussion_r705390159
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oha/default.nix b/pkgs/tools/networking/oha/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoSha256 = "1nx2lvbjflsjma5q9ck6vq499hf75w91i4h8wlzr83wqk37i7rhc";
> +
> +  nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
> +
> +  buildInputs = lib.optional stdenv.isLinux openssl
> +    ++ lib.optional stdenv.isDarwin Security;
> +
> +  # tests don't work inside the sandbox

why? tests don't work inside the sandbox is too generic. If , for example, tests require internet connection then write it.
