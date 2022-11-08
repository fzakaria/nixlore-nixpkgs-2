From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cemu: init at 2.0-10
Date: Tue, 08 Nov 2022 18:48:52 +0000
Message-ID: <198590.rc1017000531@nixpkgs.nixlore.dev>
In-Reply-To: <198590.rc1016879692@nixpkgs.nixlore.dev>
References: <198590@nixpkgs.nixlore.dev> <198590.rc1016879692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198590#discussion_r1017000531
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/cubeb/default.nix b/pkgs/development/libraries/audio/cubeb/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    # Whether to lazily load libraries with dlopen()
> +    "-DLAZY_LOAD_LIBS=${if lazyLoad then "ON" else "OFF"}"
> +  ];
> +
> +  passthru = {
> +    # For downstream users when lazyLoad is true
> +    backendLibs = [ jack2 pulseaudio sndio speexdsp ];

Good points. Maybe we should make this customizable, and have a sane default where everything is added.

If you want to open a PR I can review it later.
