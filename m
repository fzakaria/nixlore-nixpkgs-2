From: "betodealmeida" <betodealmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 23:30:16 +0000
Message-ID: <246251.rc1279976174@nixpkgs.nixlore.dev>
In-Reply-To: <246251.rc1278643538@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.rc1278643538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1279976174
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

Not sure, for VST and similar plugins you usually need to put it in a system-specific directory. I'll test if I can get rid of this phase as well!
