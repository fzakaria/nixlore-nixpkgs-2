From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 25 Aug 2023 08:35:59 +0000
Message-ID: <225904.rc1305368530@nixpkgs.nixlore.dev>
In-Reply-To: <225904.rc1200731679@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.rc1200731679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1305368530
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
> @@ -10,26 +10,37 @@
> [...]
> -    gtest
> -  ];
> +  # NOTE: buildPythonPackage only accounts for preInstallCheck, not for
> +  # preCheck
> +  checkTarget = "xtest";
> +  preInstallCheck = ''
> +    make $checkTarget
> +  '';

> This hook runs the C++ tests/doctest, not pytest. But you're right they seem to also have python tests, which this derivation currently doesn't seem to run. I should look into this

Yes I agree.
