From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Mon, 03 Apr 2023 23:11:54 +0000
Message-ID: <222273.rc1156534199@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1156504863@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1156504863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1156534199
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,242 @@
> [...]
> +
> +    # Remove the "torch" circular dependency.
> +    # Needed for `pythonImportsCheck`.
> +    # Fails to apply
> +    # (fetchpatch {
> +    #   url = "https://github.com/openai/triton/commit/fc7c0b0e437a191e421faa61494b2ff4870850f1.patch";
> +    #   hash = "sha256-f0shIqHJkVvuil2Yku7vuqWFn7VCRKFSFjYRlwx25ig=";
> +    # })

Ah ok, it reads as though someone commented it out and then forgot when they went to commit. Perhaps an explanatory comment here so that folks know how to remove or reinstate in the future?
