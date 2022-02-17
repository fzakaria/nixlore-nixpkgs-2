From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Thu, 17 Feb 2022 05:19:54 +0000
Message-ID: <160102.rc808683901@nixpkgs.nixlore.dev>
In-Reply-To: <160102.rc808446773@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev> <160102.rc808446773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#discussion_r808683901
X-GitHub-Login: veprbl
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

> Should I enable the test from the cmakeFlags of the original package by default, and just run the test without rebuilding in the testing package?

Yes.
