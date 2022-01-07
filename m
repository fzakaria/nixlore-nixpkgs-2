From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Fri, 07 Jan 2022 22:40:51 +0000
Message-ID: <153803.rc780568505@nixpkgs.nixlore.dev>
In-Reply-To: <153803.rc780399952@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev> <153803.rc780399952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#discussion_r780568505
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dura";
> +  version = "unstable-2022-01-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "tkellogg";
> +    repo = "dura";
> +    rev = "a41863879772650f2538a978ca926357bae674db";

I think the problem is that the tests [want `target/debug/dura`](https://github.com/tkellogg/dura/blob/f18bc40ccae91e5efa1ea6e183d9b8adef100f64/tests/util.rs#L98), but we won't have that.

We *can* force testing in debug mode by adding `checkType = "debug";`, which will cause the builder to build both in release and debug, but with Nixpkgs, our output is in `target/<triple>/debug/` instead (eg `target/x86_64-unknown-linux-gnu/debug/`), so it won't work either.
