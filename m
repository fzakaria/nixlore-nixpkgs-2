From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocthrust: init at 2.16.0-5.3.1
Date: Thu, 03 Nov 2022 14:55:35 +0000
Message-ID: <197705.rc1013017279@nixpkgs.nixlore.dev>
In-Reply-To: <197705.rc1012940283@nixpkgs.nixlore.dev>
References: <197705@nixpkgs.nixlore.dev> <197705.rc1012940283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197705#discussion_r1013017279
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocthrust/default.nix b/pkgs/development/libraries/rocthrust/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, rocm-device-libs
> +, rocm-comgr
> +, rocprim
> +, hip
> +, gtest ? null
> +, buildTests ? false
> +, buildBenchmarks ? false
> +, rocmVersion ? "5.3.1" # rocThrust depends on specific ROCm versions per-release

I see what you mean. Yeah, IMO the best solution is:

1. remove `rocmVersion` from the `callPackage` inputs
2. add `rocmVersion` as an attr in the `mkDerivation`

Then either:

3a. Set `broken = rocmVersion != mkDerivation`

3b. Use `assert` like you're doing now.

The thing is, in the event you'd want to patch one of these to a newer version to test compat with another `rocm`, you'd have to modify the `src`, and the person is already going to have to use `overrideAttrs`, but as written they would also need to use `override` to patch `rocmVersion`. If `rocmVersion` is in the `mkDerivation` they can get away with just `overrideAttrs`.
