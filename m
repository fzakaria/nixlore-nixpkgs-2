From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 16:26:31 +0000
Message-ID: <227420.rc1174435296@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.8c168726c51e@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.8c168726c51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174435296
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/bin.nix b/pkgs/development/python-modules/openai-triton/bin.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pythonRelaxDepsHook # torch and triton refer to each other so this hook is included to mitigate that.
> +    autoPatchelfHook
> +  ];
> +
> +  propagatedBuildInputs = [
> +    filelock
> +    lit
> +    zlib

Do we really have to propagate `zlib`? Isn't it only for `autoPatchelfHook`. If so, we should move this to `buildInputs`
