From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturinBuildHook: specify python interpreter
Date: Fri, 12 Mar 2021 14:36:31 +0000
Message-ID: <116001.rc593218725@nixpkgs.nixlore.dev>
In-Reply-To: <116001.rc592957524@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev> <116001.rc592957524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001#discussion_r593218725
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
> @@ -19,6 +19,7 @@ maturinBuildHook() {
>          --target @rustTargetPlatformSpec@ \
>          --manylinux off \
>          --strip \
> +        --interpreter $(command -v python) \

> `maturin` does _run_ the interpreter in order to extract some metadata about it, so if it's the build platform's rather than the host platform's `python`, I'm not sure that's going to work without emulation...

The terminology here is a bit confusing in Nix, `buildPlatform` is the platform on which the package is built, `hostPlatform` is the platform you are building the package for. So, if it is the build platform, it is actually going to work without emulation...

...however, I am not sure that that would be good either, isn't the Python interpreter metadata supposed to be for the platform you are building for?
