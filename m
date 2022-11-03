From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocsparse: init at 2.3.2-5.3.1
Date: Thu, 03 Nov 2022 14:00:58 +0000
Message-ID: <197455.rc1012941699@nixpkgs.nixlore.dev>
In-Reply-To: <197455.patch.20d160d49283@nixpkgs.nixlore.dev>
References: <197455@nixpkgs.nixlore.dev> <197455.patch.20d160d49283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197455#discussion_r1012941699
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsparse/default.nix b/pkgs/development/libraries/rocsparse/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +, git
> +, fetchzip ? null
> +, gtest ? null
> +, boost ? null
> +, python3Packages ? null
> +, buildTests ? false
> +, buildBenchmarks ? false # Seems to depend on tests
> +, rocmVersion ? "5.3.1" # rocSPARSE depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
