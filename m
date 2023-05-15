From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 13:49:56 +0000
Message-ID: <231940.rc1193871909@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193871909
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/tests.nix b/pkgs/top-level/module/tests.nix
> @@ -0,0 +1,115 @@
> [...]
> +      hostPlatform = "aarch64-linux";
> +      config = { allowAliases = false; allowUnfree = true; };
> +      overlays = [ overlayExample ];
> +      _optimize = args@{ pkgs, inputsSet, ... }:
> +        pkgs // { testData = args; };
> +    };
> +  };
> +  allInputsSet = {

```suggestion

  # All inputs that effect the construction of the package set / arguments to _optimize.
  # Not `_optimize` because it is not an argument to itself.
  # Not `pkgs` because it is not an argument and the result of the `_optimize` call.
  allInputsSet = {
```
