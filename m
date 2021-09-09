From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 10:15:31 +0000
Message-ID: <137069.rc705190907@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.33c833b5902b@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.33c833b5902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r705190907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -104,27 +120,22 @@ let
> [...]
> -      # Relax too strict Python packages versions dependencies.
> -      ./relax-dependencies.patch
> -      # Add missing `io_bazel_rules_docker` dependency.
> -      ./workspace.patch
> -    ];
> +    # Relax too strict Python packages versions dependencies.
> +    patchPhase = ''
> +      sed -i 's/typing_extensions ~= 3.7.4/typing_extensions >= 3.7.4/' tensorflow/tools/pip_package/setup.py

Please use substituteInPlace instead.
