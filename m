From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Fri, 25 Nov 2022 21:17:38 +0000
Message-ID: <200977.rc1032688844@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1027369844@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1027369844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1032688844
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  # probably possible to get an X server running in the build but seems hard.
> +  doCheck = false;
> +  checkPhase = ''
> +    make test
> +  '';
> +
> +  RUST_BACKTRACE = "full";
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

That worked! Thanks for the tip about `rustPlatform.bindgenHook`.
