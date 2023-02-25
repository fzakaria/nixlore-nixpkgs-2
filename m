From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Sat, 25 Feb 2023 18:04:45 +0000
Message-ID: <218166.rc1117957009@nixpkgs.nixlore.dev>
In-Reply-To: <218166@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1117957009
X-GitHub-Login: SomeoneSerge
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

Would be nice to build the python-free library as well, we could re-use that e.g. for https://github.com/NVlabs/instant-ngp/blob/master/CMakeLists.txt

...but it seems `tiny-cuda-nn` doesn't have any `install()` targets yet anyway
