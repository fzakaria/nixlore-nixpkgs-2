From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocthrust: init at 2.16.0-5.3.1
Date: Thu, 03 Nov 2022 14:43:53 +0000
Message-ID: <197705.rc1013002022@nixpkgs.nixlore.dev>
In-Reply-To: <197705.rc1012940283@nixpkgs.nixlore.dev>
References: <197705@nixpkgs.nixlore.dev> <197705.rc1012940283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197705#discussion_r1013002022
X-GitHub-Login: Madouura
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

The problem is if we do that, then we'll update all the packages which use ``hip.version`` inadvertently.
While theoretically that could be fine, it could lead to strange bugs and other package breakage.
That's why I set ``rocmVersion`` and make sure that ``rocmVersion`` is equal to ``hip.version``, so that we don't inadvertently update packages in an impure way and also ensure that we are using hip with the same rocm version as the package itself.
Would a better alternative to be ``broken = (rocmVersion != hip.version)``?
