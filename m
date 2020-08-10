From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 10:44:00 +0000
Message-ID: <94197.rc467821446@nixpkgs.nixlore.dev>
In-Reply-To: <94197.patch.2053fb35a2ab@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.patch.2053fb35a2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467821446
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rlottie/default.nix b/pkgs/development/libraries/rlottie/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DLIB_INSTALL_DIR=lib"

That looks like they should switch to `GNUInstallDirs`, see https://github.com/jtojnar/cmake-snips#creating-custom-install-path-options.

Also the generated `.pc` file will contain incorrect include path with multiple outputs: https://github.com/Samsung/rlottie/blob/e9030d6134b8d35cebc57a0bedcacb0f3942d1fa/CMakeLists.txt#L147

But it looks like there is [Meson](https://github.com/Samsung/rlottie/blob/master/meson.build) support so it might be better to use that over CMake.
