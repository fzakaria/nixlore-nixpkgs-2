From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Wed, 01 Feb 2023 07:22:47 +0000
Message-ID: <212426.rc1092843669@nixpkgs.nixlore.dev>
In-Reply-To: <212426.rc1088467665@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev> <212426.rc1088467665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1092843669
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jazz2/default.nix b/pkgs/games/jazz2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [ xorg.libSM xorg.libICE xorg.libXext ];
> +
> +  cmakeFlags = [
> +    "-DNCINE_DOWNLOAD_DEPENDENCIES=OFF"
> +    "-DGLFW_INCLUDE_DIR=${glfw}/include/GLFW"
> +    "-DLIBOPENMPT_INCLUDE_DIR=${libopenmpt.dev}/include/libopenmpt"
> +    "-DNCINE_LINUX_PACKAGE=${pname}"
> +    "-DNCINE_OVERRIDE_CONTENT_PATH=/run/current-system/sw/share/${pname}/Content"

https://github.com/deathkiller/jazz2-native/blob/master/Sources/Jazz2/ContentResolver.cpp#L104

jazz2 needs not only assets from original game but also has assets for its own features which can be also loaded from current directory when resolving `NCINE_OVERRIDE_CONTENT_PATH` fails
