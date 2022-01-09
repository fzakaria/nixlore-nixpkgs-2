From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: improve samples
Date: Sun, 09 Jan 2022 16:59:44 +0000
Message-ID: <153237.rc780806697@nixpkgs.nixlore.dev>
In-Reply-To: <153237.patch.9dac06a14dde@nixpkgs.nixlore.dev>
References: <153237@nixpkgs.nixlore.dev> <153237.patch.9dac06a14dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153237#discussion_r780806697
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
> @@ -257,7 +259,25 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.tests = callPackage ../samples { sgxMode = "SIM"; };
> +
> +  # Run tests in SGX hardware mode on an SGX-enabled machine
> +  # $(nix-build -A sgx-sdk.runTestsHW)/bin/run-tests-hw
> +  passthru.runTestsHW =
> +    let
> +      testsHW = lib.filterAttrs (_: v: v ? "name") (callPackage ../samples { sgxMode = "HW"; });
> +      testsHWLinked = linkFarmFromDrvs "wuff" (lib.attrValues testsHW);

🐶

```suggestion
      testsHWLinked = linkFarmFromDrvs "sgx-samples-hw-bundle" (lib.attrValues testsHW);
```
