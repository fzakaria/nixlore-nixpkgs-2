From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Fri, 31 Mar 2023 21:44:15 +0000
Message-ID: <222273.rc1154930477@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1146700755@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1146700755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1154930477
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,231 @@
> [...]
> +  checkInputs = [
> +    cmake # ctest
> +  ];
> +  dontUseSetuptoolsCheck = true;
> +  checkPhase =
> +    # Requires torch (circular dependency) and probably needs GPUs:
> +    # ''
> +    #   (cd test/unit/ ; ${pytest}/bin/pytest)

Updated `preCheck`, but cannot confirm if `pytestCheckHook` works because waiting for upstream to resolve the circular dependency issue. Next release
