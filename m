From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Mon, 02 Jan 2023 17:38:26 +0000
Message-ID: <208253.rc1060144027@nixpkgs.nixlore.dev>
In-Reply-To: <208253.patch.e13ee020d262@nixpkgs.nixlore.dev>
References: <208253@nixpkgs.nixlore.dev> <208253.patch.e13ee020d262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253#discussion_r1060144027
X-GitHub-Login: AndersonTorres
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
> +  passthru.libusb = libusb1.override { withExamples = true; };

Usually `passthru` comes right before `meta`.
