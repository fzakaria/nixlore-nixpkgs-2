From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 21 Apr 2023 17:56:49 +0000
Message-ID: <225904.rc1174035674@nixpkgs.nixlore.dev>
In-Reply-To: <225904.rc1168103521@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.rc1168103521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1174035674
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
> @@ -2,36 +2,49 @@
>  , stdenv
>  , fetchFromGitHub
>  , cmake
> -, gtest
> +, doctest
> +, useXsimd ? true # Test with xsimd on hydra
> +, enableAssertions ? true
> +, enableBoundChecks ? true # Verify that the test-suite passes bound checks

As https://github.com/xtensor-stack/xtensor/issues/2685#issuecomment-1511922726 points out, `enableBoundChecks` are expected to break the test-suite ✅
