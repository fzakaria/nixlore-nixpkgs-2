From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 04:03:49 +0000
Message-ID: <222273.rc1145656574@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1144231043@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1144231043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1145656574
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,189 @@
> [...]
> +  # A typo in setup.py?
> +  + ''
> +    substituteInPlace python/setup.py \
> +      --replace '"tests"' '"test"'
> +  ''
> +  # Circular dependency, cf. https://github.com/openai/triton/issues/1374
> +  + ''
> +    substituteInPlace python/setup.py --replace '"torch",' ""

Using `pythonRemoveDeps` now
