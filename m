From: "jackgerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vowpal-wabbit: 9.0.1 -> 9.6.0
Date: Mon, 28 Nov 2022 14:32:29 +0000
Message-ID: <200407.rc1033618270@nixpkgs.nixlore.dev>
In-Reply-To: <200407.rc1033086814@nixpkgs.nixlore.dev>
References: <200407@nixpkgs.nixlore.dev> <200407.rc1033086814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200407#discussion_r1033618270
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -1,42 +1,42 @@
> [...]
> -    sha256 = "sha256-ZUurY2bmTKKIW4GR4oiIpLxb6DSRUNJI/EyNSOu9D9c=";
> +    sha256 = "sha256-iSsxpeTRZjIhZaYBeoKLHl9j1aBIXWjONmAInmKvU/I=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/VowpalWabbit/vowpal_wabbit/commit/0cb410dfc885ca1ecafd1f8a962b481574fb3b82.patch";
> +      sha256 = "798246d976932a6e278d071fdff0bff57ba994a3aef58926bbf4e0bf6fa09690";

I reused the hash that was calculated when we applied the [patch in homebrew](https://github.com/Homebrew/homebrew-core/blob/c79b4baa83c7c0670c31e5f8245a3d71d5ec548c/Formula/vowpal-wabbit.rb#L27). However, I removed the `?full_index=1` url parameter and didn't realize the hash changed which of course makes sense since the file contents changed. I'll update the hash of the patch.
