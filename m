From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Wed, 16 Feb 2022 21:05:19 +0000
Message-ID: <160102.rc808452931@nixpkgs.nixlore.dev>
In-Reply-To: <160102.rc808446773@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev> <160102.rc808446773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#discussion_r808452931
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

In `xrootd/default.nix`:
```Nix
passthru.tests.test-runner = callPackage ./test-runner.nix { };
```
