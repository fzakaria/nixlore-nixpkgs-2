From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 09:41:24 +0000
Message-ID: <251365.rc1306390536@nixpkgs.nixlore.dev>
In-Reply-To: <251365.rc1306379578@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev> <251365.rc1306379578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306390536
X-GitHub-Login: alyssais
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

> There's a lot of important logic in `buildRustPackage` for configuring `cargo` correctly, especially for cross compilation. Using `stdenv.mkDerivation` means missing out on that

`buildRustPackage` and other wrappers around `mkDerivation` are horrible and should go away (because they don't compose and overriding them doesn't work), but yeah, not using `cargoBuildHook` (through `buildRustPackage` or otherwise) means missing out on stuff.  The reason to use just here was that Cargo, not being a proper build system, lacks a concept of installation, and so our options for installing the binary and supporting files are either using `just install`, or duplicating the install logic ourselves.

Is there still important logic you think we'd be missing out on if I fixed the justfile to understand cross targets?
