From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 07:24:04 +0000
Message-ID: <170346.rc858368615@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc858116097@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc858116097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r858368615
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps.sh b/pkgs/development/interpreters/python/hooks/fix-python-deps.sh
> @@ -0,0 +1,76 @@
> [...]
> +# or all '*.desktop' files placed inside the 'share/applications'
> +# folder of each `desktopItems` argument.
> +
> +declare -a relaxPythonDeps
> +declare -a unlockPythonDeps
> +declare -a removePythonDeps
> +
> +requirementsTxt="${requirementsTxt:-requirements.txt}"

Huh... It can actually, however the way I wrote this it will probably fail if this glob matches more than one file.

I think this can be fixed, though. And allowing globs is a good thing so people can do more crazy things (like `requirements{,_dev}.txt`).
