From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 02:50:56 +0000
Message-ID: <93725.rc510564882@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.4bca42a6ec4e@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.4bca42a6ec4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r510564882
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

I would prefer setting the path via meson option like e.g. gcab does:

https://github.com/NixOS/nixpkgs/blob/f2358204b1a66e79fc9306863fd4f832b7b1d990/pkgs/development/libraries/gcab/installed-tests-path.patch#L3-L9

It will be slightly more longer but much more robust.
