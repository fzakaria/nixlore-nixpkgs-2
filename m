From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Tue, 29 Sep 2020 17:10:48 +0000
Message-ID: <98813.rc496904046@nixpkgs.nixlore.dev>
In-Reply-To: <98813.rc495563719@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev> <98813.rc495563719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#discussion_r496904046
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -32,6 +32,11 @@
>  , depsExtraArgs ? {}
>  , cargoParallelTestThreads ? true
>  
> +# If set the CARGO_TARGET_DIR will be set to this directory. This will allow
> +# you to avoid rebuilding dependencies.
> +# This setting is *incompatible* with sandboxing.
> +, impureCacheDir ? null

I checked the docs and there isn't an obvious place to put this as there is no attribute reference. Is there a spot that you would recomend?
