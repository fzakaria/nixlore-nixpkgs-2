From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-wayland: set SDL environment variables
Date: Fri, 21 Apr 2023 07:32:04 +0000
Message-ID: <221396.rc1173415769@nixpkgs.nixlore.dev>
In-Reply-To: <221396.patch.729d2eea291e@nixpkgs.nixlore.dev>
References: <221396@nixpkgs.nixlore.dev> <221396.patch.729d2eea291e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221396#discussion_r1173415769
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -37,6 +37,8 @@ let
>    version = "142";
>    buildVersion = makeBuildVersion version;
>  
> +  isWayland = lib.lists.elem "-DGLEW_EGL=ON" glew.cmakeFlags;

I'd rather not depend on implementation details of `pkgs.glew`. Maybe it's better to have a `enableWayland` attribute, take both glew and glew-egl, and select both the wrapper arguments and the glew package based on `enableWayland`.
