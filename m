From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test under clang
Date: Sun, 13 Aug 2023 15:58:11 +0000
Message-ID: <248537.rc1292816391@nixpkgs.nixlore.dev>
In-Reply-To: <248537.rc1292544801@nixpkgs.nixlore.dev>
References: <248537@nixpkgs.nixlore.dev> <248537.rc1292544801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248537#discussion_r1292816391
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -21,22 +21,30 @@ stdenv.mkDerivation rec {
> [...]
> +      ] ++ lib.optionals stdenv.cc.isClang [
> +        # Clang optimizes an expected allocation away.
> +        # See https://github.com/google/glog/issues/937
> +        "DeathNoAllocNewHook.logging"
> +      ] ++ lib.optionals stdenv.isDarwin [
> +        "logging_custom_prefix"
> +        "logging"
> +        "mock-log"

Thanks, I implemented the exclusion according to your recommendation.
