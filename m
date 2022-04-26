From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 07:29:32 +0000
Message-ID: <170346.rc858373530@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc858119042@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc858119042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r858373530
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps.sh b/pkgs/development/interpreters/python/hooks/fix-python-deps.sh
> @@ -0,0 +1,76 @@
> [...]
> +}
> +
> +removePythonDepsHook() {
> +    echo "Executing removePythonDepsHook"
> +
> +    if [[ -z "$removePythonDeps" ]]; then return; fi
> +    for dep in ${removePythonDeps[@]}; do
> +        sed -r "s|${dep}[ ><=0-9.,]*||" -i "$requirementsTxt"

Yeah, it wouldn't. Also with something like `abc>=1.0b`.

Maybe I really need to write this with a proper parser, otherwise the chance of creating difficult to fix bugs is very big. I saw this one here for `requirements.txt`: https://github.com/madpah/requirements-parser (it is already in nixpkgs).

My only fear is that having a Python build step depending on Python itself can lead to some circular problems during breakage, where the failure of `requirements-parser` for example could break all other packages and make it difficult to fix. But looking at another way at least the package doesn't seem to have much dependencies: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/requirements-parser/default.nix

Not sure yet.
