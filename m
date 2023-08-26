From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 10:38:25 +0000
Message-ID: <251365.rc1306396418@nixpkgs.nixlore.dev>
In-Reply-To: <251365.rc1306379578@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev> <251365.rc1306379578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306396418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31055,6 +31055,12 @@ with pkgs;
>  
>    cordless = callPackage ../applications/networking/instant-messengers/cordless { };
>  
> +  cosmic-comp = callPackage ../applications/window-managers/cosmic/comp { };
> +
> +  cosmic-applets = callPackage ../applications/window-managers/cosmic/applets { };
> +
> +  cosmic-panel = callPackage ../applications/window-managers/cosmic/panel { };

> `buildRustPackage` and other wrappers around `mkDerivation` are horrible and should go away (because they don't compose and overriding them doesn't work)

I agree, but we need a `rustc-wrapper` in order to do that.

Using `just` for the `installPhase` totally makes sense.

> Is there still important logic you think we'd be missing out on if I fixed the justfile to understand cross targets?

Yeah, the stuff in `cargo-build-hook`:

https://github.com/NixOS/nixpkgs/blob/8c9fc0efefedf6e4a262ccf4d9eba9df7e5ef743/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L31-L45

... which falls into two categories:

1. The environment variables
2. The flags

The other issue is that because we don't have a `NIX_RUSTC_FLAGS_{COMPILE,LINK}`, 
there isn't (currently) a way for you to reference this set of environment variables and flags (https://github.com/NixOS/nixpkgs/pull/247442 fixes this for env vars but not for flags) other than by letting `buildRustPackage` drive the build.
