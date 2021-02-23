From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: support multiple `cargo` invocations
Date: Tue, 23 Feb 2021 11:28:56 +0000
Message-ID: <105825.rc580960364@nixpkgs.nixlore.dev>
In-Reply-To: <105825.patch.8d87be171e41@nixpkgs.nixlore.dev>
References: <105825@nixpkgs.nixlore.dev> <105825.patch.8d87be171e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105825#discussion_r580960364
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -35,6 +35,7 @@
>  , cargoUpdateHook ? ""
>  , cargoDepsHook ? ""
>  , cargoBuildFlags ? []
> +, cargoBuildFlagsMultiple ? []

I agree with @symphorien . And I don't think it is bikeshedding, API complexity and maintainability should be considered in changes. The `buildRustPackage` API is already quite complex as it is. Unless this use-case becomes very frequent in nixpkgs, I think it is better that projects that need to do multiple builds with different feature flags use their own `buildPhase`.

As @lopsided98 mentions, such cases are very well handled by `buildRustCrate` plus `crate2nix`, since it compiles every crate as a separate output path.

> I hadn't seen that, thanks. I would prefer if the mechanism lived in nixpkgs itself, so I'm suggesting that we do merge this PR. I'll also take a look at crate2nix nonetheless.

`crate2nix` is in nixpkgs and uses the `buildRustCrate` functionality in nixpkgs. If you do not want to add a `Cargo.nix` file in your repository and keep it up to date, `crate2nix` also supports IFD to generate the Nix from `Cargo.lock`.
