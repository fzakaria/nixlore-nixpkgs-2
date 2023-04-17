From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Mon, 17 Apr 2023 02:33:12 +0000
Message-ID: <225904.rc1168103521@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1168103521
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

Motivated by https://github.com/xtensor-stack/xtensor/issues/2685
