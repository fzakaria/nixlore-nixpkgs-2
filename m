From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Sun, 13 Nov 2022 10:15:25 +0000
Message-ID: <200757.rc1020876591@nixpkgs.nixlore.dev>
In-Reply-To: <200757.rc1020876398@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev> <200757.rc1020876398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1020876591
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/make-test-hardware.nix b/nixos/tests/make-test-hardware.nix
> @@ -0,0 +1,32 @@
> [...]
> +  requiredSystemFeatures = [ "nixos-test" ];
> +
> +  buildCommand = ''
> +    mkdir -p $out
> +
> +    if ${sandboxPathsTest}; then
> +      echo 'Run this test as *root* with `--option extra-sandbox-paths '"'${sandboxPathsList}'"'` and a GPU'
> +      exit 1

If we are already give up on impurity could we not just have scripts that run outside the nix sandbox and people with the appropriate hardware would run those? Than we also don't need to remember all those sandbox flags.
