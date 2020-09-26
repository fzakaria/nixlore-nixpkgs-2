From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 12:28:38 +0000
Message-ID: <98813.rc495452026@nixpkgs.nixlore.dev>
In-Reply-To: <98813.patch.f7745fd1c0e6@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev> <98813.patch.f7745fd1c0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#discussion_r495452026
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -75,8 +80,17 @@ let
> [...]
> +
> +  releaseDirPrefix = if impureCacheDir == null
> +    then "target"
> +    else
> +      assert
> +        stdenv.lib.assertMsg (stdenv.lib.hasPrefix "/" impureCacheDir)
> +        "impureCacheDir must be an absolute path.";
> +      impureCacheDir;

Maybe `impureCacheDir` could just be renamed `cacheDir` (or perhaps `targetDir`) with the default set to `"target"`? Then this absolute path check is not necessary.

I think this would be a good compromise, because then the derivation does not encourage impure use, but anyone who is willing to disable the Nix sandbox could still set it to an absolute directory. I guess setting `CARGO_TARGET_DIR` to `target` as a result does not have a negative impact, except for causing a lot of rebuilds ;).
