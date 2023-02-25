From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Sat, 25 Feb 2023 18:09:32 +0000
Message-ID: <218166.rc1117957525@nixpkgs.nixlore.dev>
In-Reply-To: <218166.rc1117957009@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.rc1117957009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1117957525
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiny-cuda-nn/default.nix b/pkgs/development/python-modules/tiny-cuda-nn/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +      owner = "NVlabs";
> +      repo = name;
> +      rev = "v${version}";
> +      fetchSubmodules = true;
> +      hash = "sha256-qW6Fk2GB71fvZSsfu+mykabSxEKvaikZ/pQQZUycOy0=";
> +    };
> +
> +    sourceRoot = "source/bindings/torch";

Originally I had done something like that and intended to use the toPythonModule command but when I saw there were no install targets I gave up.

In that case, should I make a custom install phase? Or is it enough to set `dontInstall = true;` and the derivation will have just the built libraries?
