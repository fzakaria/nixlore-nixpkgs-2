From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 20:23:42 +0000
Message-ID: <170346.rc859113416@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc858119042@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc858119042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859113416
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

Switched to a proper parse, so I think this kinda of issue shouldn't be a problem anymore.
