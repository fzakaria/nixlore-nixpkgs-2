From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: add support for aarch64 platforms
Date: Thu, 30 Jun 2022 01:27:53 +0000
Message-ID: <179649.rc910529213@nixpkgs.nixlore.dev>
In-Reply-To: <179649.rc910524072@nixpkgs.nixlore.dev>
References: <179649@nixpkgs.nixlore.dev> <179649.rc910524072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179649#discussion_r910529213
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -60,58 +70,84 @@ stdenv.mkDerivation rec {
> [...]
> +    sed -i '17ilink_directories(${luajit}/lib)' CMakeLists.txt
> +  '';
> +
> +  configurePhase = ''
> +    export FORCE_GIT_VERSION=${version}
> +    mkdir build-dir
> +    cd build-dir
> +    cmake -DCMAKE_INSTALL_PREFIX=$out ..

I'm doing this because the package doesn't build in either the root or the `build` folder, which is not empty in the repo. #170697 should be relevant.
