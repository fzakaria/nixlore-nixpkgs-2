From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Thu, 17 Feb 2022 05:04:53 +0000
Message-ID: <160102.rc808678630@nixpkgs.nixlore.dev>
In-Reply-To: <160102.rc808446773@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev> <160102.rc808446773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#discussion_r808678630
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

The menu stated in section [installCheckPhase](https://nixos.org/manual/nixpkgs/stable/#ssec-installCheck-phase)

> It is often better to add tests that are not part of the source distribution to passthru.tests (see [Section 7.1.12, “tests”](https://nixos.org/manual/nixpkgs/stable/#var-meta-tests)). This avoids adding overhead to every build and enables us to run them independently.

Should I enable the test from the cmakeFlags of the original package by default, and just run the test without rebuilding in the testing package?
