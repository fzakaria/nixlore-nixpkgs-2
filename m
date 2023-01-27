From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Fri, 27 Jan 2023 00:24:24 +0000
Message-ID: <212426.rc1088470744@nixpkgs.nixlore.dev>
In-Reply-To: <212426.rc1088467665@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev> <212426.rc1088467665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1088470744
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

I guess patching the source would be a solution but I doubt in myself that I'll be able to do that.

imo it really only matters for having nice experience with the .desktop file which won't be available on systems with standalone Nix anyway(?)

btw: This is only for autodetecting assets that come with the reimplementation. If it can't detect these files then it will check current working directory, so user can copy assets from /nix/store and let's not forget that they need to obtain and manually install assets from the original game. Check edits on PR because before I contacted the upstream I tried to explain it there.
