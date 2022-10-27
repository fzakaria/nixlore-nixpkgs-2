From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hip: fix cmake installation directories
Date: Thu, 27 Oct 2022 10:05:36 +0000
Message-ID: <197838.rc1006672204@nixpkgs.nixlore.dev>
In-Reply-To: <197838.rc1006537286@nixpkgs.nixlore.dev>
References: <197838@nixpkgs.nixlore.dev> <197838.rc1006537286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197838#discussion_r1006672204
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

Hip, they are making incorrect assumptions:

- https://github.com/ROCm-Developer-Tools/hipamd/blob/928684dfed0fb4a8a14c6d5d79014324f3218d82/CMakeLists.txt#L44
- https://github.com/ROCm-Developer-Tools/hipamd/blob/928684dfed0fb4a8a14c6d5d79014324f3218d82/CMakeLists.txt#L280-L282
- https://github.com/ROCm-Developer-Tools/hipamd/blob/928684dfed0fb4a8a14c6d5d79014324f3218d82/CMakeLists.txt#L363-L364
- https://github.com/ROCm-Developer-Tools/hipamd/blob/928684dfed0fb4a8a14c6d5d79014324f3218d82/CMakeLists.txt#L475
