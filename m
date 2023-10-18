From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Wed, 18 Oct 2023 09:58:08 +0000
Message-ID: <258328.rc1363595066@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1355354497@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1355354497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1363595066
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

Something like https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887?u=sergek:

>  `# Phases attrs are ordered exactly as they're executed in setup.sh`

That being said, it's just a convention
