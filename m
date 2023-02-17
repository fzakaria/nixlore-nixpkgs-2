From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 20:10:07 +0000
Message-ID: <213871.rc1110309398@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110104104@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110104104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110309398
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
> @@ -0,0 +1,150 @@
> [...]
> +  pkgs ? import nixpkgsSource {
> +    config.allowUnfree = true;
> +  },
> +  */
> +
> +  # If you want to use the in-tree version of nixpkgs:
> +  pkgs ? import ../../../../.. {
> +    config.allowUnfree = true;

yes! there's no need to source them by any other nix file, except my idea that we could run them in the tests-suit in CI, which is failed because of this exact reason. But in the end, we need to have some examples, and as I mentioned [before](https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110277358), it can be run only locally. Additionally, there's another `shell.nix` file in the `examples` directory with the same conditions.
