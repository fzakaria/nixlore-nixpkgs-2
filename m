From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Wed, 18 Oct 2023 10:00:03 +0000
Message-ID: <258328.rc1363597525@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1355354497@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1355354497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1363597525
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -170,70 +81,86 @@ buildPythonPackage {
> [...]
>  
> -  propagatedBuildInputs = [
> -    filelock
> -  ];
> +  propagatedBuildInputs = [ filelock ];
> +
> +  postPatch = let
> +    # Bash was getting weird without linting,

But also generally big formatting changes are undesirable because they're inconvenient to review, especially when formatting changes are entangled with functional changes
