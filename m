From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 12 May 2021 14:17:31 +0000
Message-ID: <122687.rc631084289@nixpkgs.nixlore.dev>
In-Reply-To: <122687.r657945342@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.r657945342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r631084289
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -54,16 +54,33 @@ buildPythonPackage rec {
> [...]
> +
> +  pytestFlagsArray = [
> +    "--pyargs sklearn"
> +    # verbose build outputs needed to debug hard-to-reproduce hydra failures
> +    "-v"
> +  ];
> +
> +  disabledTests = lib.optionals stdenv.isDarwin [

I'd say these should be disabled on all platforms, not just darwin.
