From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: set CARGO_FEATURE_* when running the build script
Date: Sat, 13 Jun 2020 11:49:22 +0000
Message-ID: <90193.rc439733069@nixpkgs.nixlore.dev>
In-Reply-To: <90193.rc439732507@nixpkgs.nixlore.dev>
References: <90193@nixpkgs.nixlore.dev> <90193.rc439732507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90193#discussion_r439733069
X-GitHub-Login: danieldk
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

Good point! I'll add that to the PR.
