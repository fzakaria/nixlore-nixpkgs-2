From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: set CARGO_FEATURE_* when running the build script
Date: Sat, 13 Jun 2020 11:39:17 +0000
Message-ID: <90193.rc439732507@nixpkgs.nixlore.dev>
In-Reply-To: <90193.patch.fe50bab788fd@nixpkgs.nixlore.dev>
References: <90193@nixpkgs.nixlore.dev> <90193.patch.fe50bab788fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90193#discussion_r439732507
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
> @@ -344,6 +344,21 @@ let
> [...]
>        };
> +      buildScriptFeatures = {
> +        crateName = "foo";
> +        features = [ "some-feature" "crate/another_feature" ];
> +        src = symlinkJoin {
> +          name = "build-script-and-main";
> +          paths = [
> +            (mkBin  "src/main.rs")

Should also test that the environment variable is _not_ seen by either `build.rs` nor `src/main.rs` at compile time (e.g. via `env!()` or `option_env!()`).

(I have tested this and the variable appears to be set _only_ when cargo executes build script).
