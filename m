From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Tue, 26 Jul 2022 08:12:05 +0000
Message-ID: <182909.rc929659351@nixpkgs.nixlore.dev>
In-Reply-To: <182909.rc929655587@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev> <182909.rc929655587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909#discussion_r929659351
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-headers/fix-cmakelists-darwin.patch b/pkgs/development/libraries/opencl-headers/fix-cmakelists-darwin.patch
> @@ -0,0 +1,25 @@
> [...]
> ++++ b/CMakeLists.txt	2022-07-25 23:03:21.785394845 -0400
> +@@ -22,8 +22,8 @@
> + 
> + if(CMAKE_SYSTEM_NAME MATCHES Darwin)
> +   execute_process(
> +-    COMMAND ln -shf ${CMAKE_CURRENT_SOURCE_DIR}/CL ${CMAKE_CURRENT_BINARY_DIR}/CL
> +-    COMMAND ln -shf ${CMAKE_CURRENT_SOURCE_DIR}/CL ${CMAKE_CURRENT_BINARY_DIR}/OpenCL
> ++    COMMAND ln -snf ${CMAKE_CURRENT_SOURCE_DIR}/CL ${CMAKE_CURRENT_BINARY_DIR}/CL

Yes, `-h` is a BSD `ln` flag, that's why I had to patch it. It supports `-n` for compatibility, so it works in both BSD and GNU versions.

And also yes, I could send them upstream, but laziness was stronger, I was doing a few more PR in here.
