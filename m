From: "betodealmeida" <betodealmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Tue, 01 Aug 2023 01:23:37 +0000
Message-ID: <246251.rc1280022693@nixpkgs.nixlore.dev>
In-Reply-To: <246251.rc1278643538@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.rc1278643538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1280022693
X-GitHub-Login: betodealmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cmake . -B cmake-build
> +  '';
> +
> +  buildPhase = ''
> +    cmake --build cmake-build --target all
> +  '';
> +
> +  installPhase = ''

I think this is needed (though I did get rid of `/build/`). The original [CMakeLists.txt](https://github.com/mourednik/argotlunar/blob/2.1.0/CMakeLists.txt) file installs the plugin to `$HOME/.vst3`, but from my limited experience with NixOS the expected location for user plugins is `$HOME/.nix-profile/lib/vst3/`.
