From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Sun, 16 Apr 2023 19:52:46 +0000
Message-ID: <225904.rc1168010195@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.a707311db8c2@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.a707311db8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1168010195
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -1,35 +1,34 @@
> [...]
>      let
>        # Upstream Issue: https://github.com/xtensor-stack/xsimd/issues/456
> -      filteredTests = lib.optionals stdenv.hostPlatform.isDarwin [
> -        "error_gamma_test/*"
> +      excludeTestCases = lib.optionals stdenv.hostPlatform.isDarwin [
> +        "*gamma*" # The actual test-case name is "[gamma error]"
>        ];
> +      testCommand = ''./test/test_xsimd --test-case-exclude="${builtins.concatStringsSep "," excludeTestCases}"'';

I'd rather this were a doctest setup hook or something, but I don't think I'm going to be the one to write it
