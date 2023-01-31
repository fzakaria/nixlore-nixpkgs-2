From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 21:06:18 +0000
Message-ID: <213845.rc1092481333@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1092476649@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1092476649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1092481333
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -31,7 +31,69 @@ mesonConfigurePhase() {
> [...]
> +
> +    localFlagsArray=(
> +        -j$NIX_BUILD_CORES
> +        $mesonBuildFlags "${mesonBuildFlags[@]}"
> +    )
> +
> +    echoCmd 'build flags' "${flagsArray[@]}"
> +    TERM=dumb meson compile "${flagsArray[@]}"

It's for Ninja (which `setup` doesn't run). https://github.com/NixOS/nixpkgs/pull/179027
