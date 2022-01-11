From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Tue, 11 Jan 2022 21:27:47 +0000
Message-ID: <152936.rc782537823@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc777773326@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc777773326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r782537823
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,195 @@
> [...]
> +    ++ optional fdkSupport         fdk_aac
> +    ++ optional jackaudioSupport   libjack2
> +    ++ optional pulseSupport       libpulseaudio
> +    ++ optional sndioSupport       sndio
> +    ++ optional udevSupport        udev;
> +
> +  postPatch = ''
> +    # Manually prepare all our externals instead of fetching git submodules.

From my other comment:

> I have written a small script which fetches the submodules, and exports the data `fetchFromGitHub` needs as a json file. The idea is to use `lib.importJSON` on that, and extract the result to the location citra expects. It was fun to write, but I think it's just not practical to maintain. The script is currently very unfinished, and I'm not really motivated to work on it. Here's the current (messy) state: [IvarWithoutBones@4e155ef](https://github.com/IvarWithoutBones/nixpkgs/commit/4e155ef7fee11283d5dd15ae975f615c01f51bc4).
> 
> I think a better option would be working with upstream, to properly devendor these. Dynarmic is an dependency of Citra and yuzu (currently a submodule) which takes ages to compile. It recently added an cmake install target[[1](https://github.com/merryhime/dynarmic/pull/652)], adding support for that in upstream yuzu and citra would make testing much faster. Right now maintaining yuzu is kind of a pain for me, since I don't have a very fast computer.
> 
> I hope adding support for it shouldn't be that difficult, though I'm not extremely familair with CMake.
