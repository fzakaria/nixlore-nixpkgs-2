From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 12:33:01 +0000
Message-ID: <170346.rc859741880@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc859727028@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc859727028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859741880
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps.sh b/pkgs/development/interpreters/python/hooks/fix-python-deps.sh
> @@ -0,0 +1,36 @@
> [...]
> +export relaxPythonDeps
> +export removePythonDeps
> +export NIX_DEBUG
> +
> +fixPythonDepsHook() {
> +    echo "Executing fixPythonDepsHook"
> +
> +    @pythonInterpreter@ @fixPythonDepsHookPy@

Sure.

I will probably rename this file again though. I was thinking how I am going to implement it for `setup.py` and my conclusion is that it is better to be 2 different Python scripts (in the same build hook).
