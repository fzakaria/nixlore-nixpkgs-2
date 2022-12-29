From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Thu, 29 Dec 2022 19:09:42 +0000
Message-ID: <208253.rc1059111025@nixpkgs.nixlore.dev>
In-Reply-To: <208253.rc1059108321@nixpkgs.nixlore.dev>
References: <208253@nixpkgs.nixlore.dev> <208253.rc1059108321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253#discussion_r1059111025
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -1,37 +1,30 @@
> [...]
> +, libusb1
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "fxload";
> -  version = "2002.04.11";
> +  version = libusb1.version;
> +  libusb = libusb1.override { withExamples = true; };

It's for values that are made available from the built derivation (e.g. so someone could do `fxload.libusb` elsewhere to get the value) and it does not get passed to the builder as it would here. I imagine it should be either a passthru attr or in a `let ... in` statement since there's no reason to pass it to the builder, but I'll defer to someone more authoritative if anyone else chimes in saying otherwise

Passthru in docs: https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-passthru
