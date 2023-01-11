From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dcmkt build
Date: Wed, 11 Jan 2023 20:53:20 +0000
Message-ID: <206265.rc1067447291@nixpkgs.nixlore.dev>
In-Reply-To: <206265.rc1067382061@nixpkgs.nixlore.dev>
References: <206265@nixpkgs.nixlore.dev> <206265.rc1067382061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206265#discussion_r1067447291
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/0001-Fix-cmake.patch b/pkgs/applications/science/medicine/dcmtk/0001-Fix-cmake.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 13c79c0d5..b1edf725c 100644
> +--- a/CMake/dcmtk.pc.in
> ++++ b/CMake/dcmtk.pc.in
> +@@ -1,6 +1,6 @@
> +  prefix="@CMAKE_INSTALL_PREFIX@"
> +  exec_prefix="${prefix}"
> +- libdir="${prefix}/@CMAKE_INSTALL_LIBDIR@"
> ++ libdir=@CMAKE_INSTALL_FULL_LIBDIR@"

this PR as is seems to work, perhaps the other hunk is specific to non-nix builds
