From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Fri, 09 Jul 2021 23:11:06 +0000
Message-ID: <129573.rc667249590@nixpkgs.nixlore.dev>
In-Reply-To: <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r667249590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    # "-DUSE_DEVICE_TREZOR=ON"
> +    # "-DBUILD_GUI_DEPS=ON"
> +    "-DReadline_ROOT_DIR=${readline.dev}"
> +    # It build with shared libs but doesn't install them. Fail.
> +    # "-DBUILD_SHARED_LIBS=ON"

if the binaries still link against them, they should be installed
