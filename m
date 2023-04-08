From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Sat, 08 Apr 2023 11:07:54 +0000
Message-ID: <224814.rc1161098502@nixpkgs.nixlore.dev>
In-Reply-To: <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1161098502
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -4,22 +4,27 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-JwrTwCn4qXcjXjy4cPYM3WCblJS0J5Xxnc6WESMwCpU=";
> +    sha256 = "sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=";
>    };
>  
> -  cargoSha256 = "sha256-p3q5S6IFQQgNp/MHGSUE1DVLFyMLWDTv/dxrUACKSWo=";
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

This is IFD (import from derivation), which is not allowed in Nixpkgs.  You need to commit the lockfile in the package directory.
