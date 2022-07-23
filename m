From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sat, 23 Jul 2022 10:32:36 +0000
Message-ID: <181963.rc928107714@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923959178@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923959178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928107714
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, git, fetchgit }:
> +
> +stdenv.mkDerivation {
> +  name = "ble.sh";
> +  version = "0.3.3";
> +
> +  nativeBuildInputs = [ git ];

@SuperSandro2000 Let me correct myself. I have written above that

> I guess we don't need it as far as we specify `fetchSubmodules = true`?

but I was forgetting that the build-time dependency on `git` is not only for fetching submodules. We also need `git` to determine the embedded version string of `ble.sh`. The command `git` is called by [this line](https://github.com/akinomyoga/ble.sh/blob/a45077599d5c48d946de6e9b3c4baaaae9fc2633/ble.pp#L64) and [this line](https://github.com/akinomyoga/ble.sh/blob/a45077599d5c48d946de6e9b3c4baaaae9fc2633/ble.pp#L1490) at the build time.
