From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 10:43:53 +0000
Message-ID: <112477.rc602702880@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602702880
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +    runHook preInstall
> +
> +    mix release --no-deps-check --path "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''

Can we somehow keep `postFixup` and `preFixup` untouched, such that we can use it to do our own fixups?

Also there is a file called `start` somewhere in the generated release, which is a shell script with a variable set `ROOTDIR` to the "systems" erlang installation, which again results in the system erlang kept as a runtime dependency in the closure.

It seems to be safe to just substitute it with an empty string.

I do it like this in my builds:

https://github.com/NobbZ/ts_helper/blob/a4f3b5631eaa6689cb1a1e8e080fe36ee4b84585/flake.nix#L82-L85

I'm going back and forth in hardcoding `disallowedReferences` to disallow the erlang runtime used for building in this builder in general.
