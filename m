From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: make auditable the default
Date: Mon, 27 Mar 2023 01:37:55 +0000
Message-ID: <223320.rc1148703460@nixpkgs.nixlore.dev>
In-Reply-To: <223320.rc1148697199@nixpkgs.nixlore.dev>
References: <223320@nixpkgs.nixlore.dev> <223320.rc1148697199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223320#discussion_r1148703460
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -30,6 +30,7 @@ rec {
>        description = "A safe, concurrent, practical language";
>        maintainers = with maintainers; [ qknight ];
>        license = [ licenses.mit licenses.asl20 ];
> +      platforms = platforms.all;

Is `cargo-auditable` being built with rust/cargo from binary bootstrap instead of the rust/cargo that we've built from source?
