From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sun, 02 May 2021 17:55:11 +0000
Message-ID: <121405.rc624731631@nixpkgs.nixlore.dev>
In-Reply-To: <121405.patch.8776e9a6eda2@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev> <121405.patch.8776e9a6eda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#discussion_r624731631
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -24,62 +12,33 @@ stdenv.mkDerivation rec {
> [...]
> -    zig build -Dman-pages -Drelease-safe -Dxwayland --prefix $out install
> -    runHook postInstall
> +    zig build -Drelease-safe -Dxwayland -Dman-pages --prefix $out install
>    '';
>  
> +  nativeBuildInputs = [ zig wayland scdoc pkg-config ];
> +
> +  installFlags = [ "DESTDIR=$(out)" ];

It should not be needed. DESTDIR has [the same semantics](https://github.com/ziglang/zig/issues/2929) of autotools' DESTDIR variable; therefore, it is not useful for Nix. 

DESTDIR is useful for classic package managers/build scripts like Slackbuilds or PKGBUILDs.
