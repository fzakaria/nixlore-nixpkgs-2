From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hip: fix cmake installation directories
Date: Thu, 27 Oct 2022 08:07:19 +0000
Message-ID: <197838.rc1006537286@nixpkgs.nixlore.dev>
In-Reply-To: <197838.patch.28dba7a69765@nixpkgs.nixlore.dev>
References: <197838@nixpkgs.nixlore.dev> <197838.patch.28dba7a69765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197838#discussion_r1006537286
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -154,6 +154,9 @@ stdenv.mkDerivation rec {
>      "-DHIP_COMMON_DIR=${hip}"
>      "-DROCCLR_PATH=${rocclr}"
>      "-DHIP_VERSION_BUILD_ID=0"
> +    "-DCMAKE_INSTALL_BINDIR=bin"

This should be ideally fixed upstream, see https://github.com/jtojnar/cmake-snips#assuming-cmake_install_dir-is-relative-path
