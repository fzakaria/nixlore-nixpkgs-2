From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:35:37 +0000
Message-ID: <93725.rc511112156@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510564882@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510564882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511112156
X-GitHub-Login: jtojnar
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

I cherry-picked these into GNOME branch with the suggestion applied:

https://github.com/NixOS/nixpkgs/commit/59445069e60746af7939911d58137c3e8ce649ae
https://github.com/NixOS/nixpkgs/commit/8c21e43c9c22a74bcb735483b0906127274f2724
https://github.com/NixOS/nixpkgs/commit/c838006f6076d770170b3cce2db25eb78ee0ce35
