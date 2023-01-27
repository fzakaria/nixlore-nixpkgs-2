From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Fri, 27 Jan 2023 00:17:28 +0000
Message-ID: <212426.rc1088467665@nixpkgs.nixlore.dev>
In-Reply-To: <212426@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1088467665
X-GitHub-Login: SuperSandro2000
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

That will not work on systems that just use the nix package manager. Not sure what other options we have to solve this.
