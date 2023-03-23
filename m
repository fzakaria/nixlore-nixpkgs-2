From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 13:20:00 +0000
Message-ID: <222273.rc1146188066@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146188066
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +
> +  # Ultimately, torch is our test suite:
> +  passthru.tests = {
> +    inherit torchWithRocm;
> +  };
> +
> +  pythonRemoveDeps = [
> +    # Circular dependency, cf. https://github.com/openai/triton/issues/1374

The dependency was removed from `setup.py` in https://github.com/openai/triton/pull/1389, but the imports are still there
