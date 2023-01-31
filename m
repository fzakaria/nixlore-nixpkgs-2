From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Tue, 31 Jan 2023 22:18:01 +0000
Message-ID: <213845.rc1092540719@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1092476649@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1092476649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1092540719
X-GitHub-Login: eli-schwartz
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

They do, because Meson doesn't know whether you called `ninja` immediately beforehand. But since you *did*, it should just print out:
```
ninja: no work to do.
```
