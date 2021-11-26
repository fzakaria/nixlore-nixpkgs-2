From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: init at 0.5.0
Date: Fri, 26 Nov 2021 17:02:33 +0000
Message-ID: <147297.rc757629514@nixpkgs.nixlore.dev>
In-Reply-To: <147297.rc756819842@nixpkgs.nixlore.dev>
References: <147297@nixpkgs.nixlore.dev> <147297.rc756819842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147297#discussion_r757629514
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-mirror/default.nix b/pkgs/tools/wayland/wl-mirror/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    (
> +      cd "$sourceRoot"
> +      sed -i 's@WL_PROTOCOL_DIR "/usr@WL_PROTOCOL_DIR "${wayland-protocols}@g' CMakeLists.txt
> +      sed -i 's@WLR_PROTOCOL_DIR "/usr@WLR_PROTOCOL_DIR "${wlr-protocols}@g' CMakeLists.txt
> +    )
> +  '';
> +
> +  nativeBuildInputs = [ cmake meson ninja pkg-config wayland-scanner ];

cmake is necessary yes - needed for upstream build.
