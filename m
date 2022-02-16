From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Wed, 16 Feb 2022 20:58:58 +0000
Message-ID: <160102.rc808448269@nixpkgs.nixlore.dev>
In-Reply-To: <160102.rc808446773@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev> <160102.rc808446773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#discussion_r808448269
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xrootd/test-runner.nix b/pkgs/tools/networking/xrootd/test-runner.nix
> @@ -0,0 +1,34 @@
> [...]
> +, xrootd
> +}:
> +
> +xrootd.overrideAttrs (oldAttrs: {
> +  passthru.tests = lib.removeAttrs "test-runner" (oldAttrs.passthru.tests or { });
> +
> +  cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
> +    "-DENABLE_TESTS=TRUE"

`test-runner.nix` is meant to be imported as `passthru.tests.test-runner` by the main package, and the test is always run by the CI / by nixpkgs-review.

I'm not sure if there would be some infinite recursion when `passthru.tests.test-runner` takes itself as a passthru test, so I ask it to drop the attribute.
