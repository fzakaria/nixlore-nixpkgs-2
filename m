From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: 0.25.0 -> 0.26.1
Date: Tue, 10 Jan 2023 18:21:56 +0000
Message-ID: <209934.rc1066145182@nixpkgs.nixlore.dev>
In-Reply-To: <209934.rc1065934491@nixpkgs.nixlore.dev>
References: <209934@nixpkgs.nixlore.dev> <209934.rc1065934491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209934#discussion_r1066145182
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -29,29 +40,28 @@ buildPythonPackage rec {
> [...]
> -    pandas
> -    pandas-stubs
> +    aiohttp
>      requests
>      tqdm
> +  ] ++ lib.optionals (pythonOlder "3.8") [
>      typing-extensions
>    ];

Are you suggesting that we include all optional dependencies in `propagatedBuildInputs`?

I asked because in #194919 `passthru.optional-dependencies` was created. Before that change was made I used to just include all dependencies (optional or otherwise) in `propagatedBuildInputs`. I had assumed that change was made so that by default the packages would not include the optional dependencies, while giving folks an easy way to add the additional dependencies themselves if they wanted to include them. Which made sense to me.

I made the change to `openai` (defined in `all-packages.nix`) to include all the optional dependencies, so that folks using the Python package for the CLI utility would get all the functionality by default, while allowing folks who are using the Python package as a library to use `pythonXPackages.openai` and include only the optional dependencies they wanted/needed if any.

(Of course it may be that I'm confused or misunderstanding you, and therefore my comment doesn't make much sense. If that's the case, sorry about that.)
