From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Fri, 27 Jan 2023 00:20:18 +0000
Message-ID: <212426.rc1088469051@nixpkgs.nixlore.dev>
In-Reply-To: <212426.rc1088467781@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev> <212426.rc1088467781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1088469051
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jazz2/default.nix b/pkgs/games/jazz2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "jazz2-native";
> +    rev = version;
> +    sha256 = "sha256-VJqF6fvg3kYVl4zWuo4z4QuDFRGWq5B4N0u/cI7jaKo=";
> +  };
> +
> +  buildInputs = [ libGL SDL2 zlib glew glfw openal libvorbis libopenmpt ];
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ xorg.libSM xorg.libICE xorg.libXext ];

It crashed without xorg.libSM so before adding only this one and rebuilding - I checked executable with ldd and it was showing that these 3 were missing so I explicitly added them all
