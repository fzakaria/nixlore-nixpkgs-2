From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 23 Nov 2023 00:56:44 +0000
Message-ID: <259068.rc1402831548@nixpkgs.nixlore.dev>
In-Reply-To: <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.patch.8cb8035e87d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1402831548
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch b/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch
> @@ -0,0 +1,1128 @@
> [...]
> +diff --git a/cmake/Modules/FindCUDAToolkit.cmake b/cmake/Modules/FindCUDAToolkit.cmake
> +deleted file mode 100644
> +index 7c8a79c5493..00000000000
> +--- a/cmake/Modules/FindCUDAToolkit.cmake
> ++++ /dev/null
> +@@ -1,1073 +0,0 @@
> +-
> +-# This module is back-ported from CMake 3.17 and above to work with CMake 3.10

Ouch. On the second thought, we probably want to keep `rm cmake/Modules/FindCUDAToolkit.cmake` as a postPatch command. That way we won't get any conflicts if upstream modifies their vendored module (we don't want to, because we always wan to use the kitware's module), but we would get one if they change how it's used (we want to get those, because they signal that something relevant might have changed). We'd also keep the diff smaller. Ie it'd be a more maintainable and readable patch
