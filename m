From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 07 Aug 2023 17:35:58 +0000
Message-ID: <245527.rc1286196898@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1286196898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/capstone4.nix b/pkgs/development/python-modules/capstone/capstone4.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
> +  # otherwise, bdist_wheel may detect "macosx_10_6_arm64" which doesn't make sense.
> +  setupPyBuildFlags = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ "--plat-name" "macosx_11_0" ];
> +
> +  propagatedBuildInputs = [ setuptools ];
> +
> +  checkPhase = ''
> +    mv capstone capstone.hidden

We could also just rm it because we are not using it for anything else anyway
