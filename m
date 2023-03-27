From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: make auditable the default
Date: Mon, 27 Mar 2023 01:31:55 +0000
Message-ID: <223320.rc1148701631@nixpkgs.nixlore.dev>
In-Reply-To: <223320.rc1148697199@nixpkgs.nixlore.dev>
References: <223320@nixpkgs.nixlore.dev> <223320.rc1148697199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223320#discussion_r1148701631
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -30,6 +30,7 @@ rec {
>        description = "A safe, concurrent, practical language";
>        maintainers = with maintainers; [ qknight ];
>        license = [ licenses.mit licenses.asl20 ];
> +      platforms = platforms.all;

I had to change how `cargo-auditable` is bootstrapped so `cargo` doesn't depend on itself, though I'm not sure why the change would require boostrap binaries to need `meta.platforms`
