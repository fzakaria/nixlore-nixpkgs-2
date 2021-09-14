From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fclones: add Darwin support, bump 0.14.0 -> 0.15.0
Date: Tue, 14 Sep 2021 08:12:07 +0000
Message-ID: <137626.rc708023339@nixpkgs.nixlore.dev>
In-Reply-To: <137626.rc707918856@nixpkgs.nixlore.dev>
References: <137626@nixpkgs.nixlore.dev> <137626.rc707918856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137626#discussion_r708023339
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -1,20 +1,27 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ udev ];
> +  buildInputs = [ ] ++ lib.optionals (stdenv.isDarwin) [
> +    AppKit
> +    libiconv
> +  ];
>  
>    # tests in dedupe.rs fail due to

Tests pass for me on Linux, but [this](https://github.com/pkolaczk/fclones/blob/959b467ef95e8b7e3d27088c7e36eaa0ae9d0381/src/device.rs#L321) specific one fails on an M1 Mac running Nix with `system = x86_64-darwin` set.
