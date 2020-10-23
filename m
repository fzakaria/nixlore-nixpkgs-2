From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:38:39 +0000
Message-ID: <93725.rc511114033@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510564882@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510564882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511114033
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -33,18 +37,37 @@ let
> [...]
> +    # Break up a dependency cycle between outputs.
> +    ./alsa-profiles-use-libdir.patch
> +    # Move installed tests into their own output.
> +    ./installed-tests-path.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace meson.build --subst-var-by installed_tests_dir "$installedTests"

This is a far better idea. I just implemented it.
