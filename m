From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sun, 27 Sep 2020 11:36:44 +0000
Message-ID: <98813.rc495563719@nixpkgs.nixlore.dev>
In-Reply-To: <98813.patch.f7745fd1c0e6@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev> <98813.patch.f7745fd1c0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#discussion_r495563719
X-GitHub-Login: Mic92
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

This also should be in the manual, ideally with an example. I assume one could use a relaxed sandbox, where only the rust package is built impure (`__noChroot = true;`)
