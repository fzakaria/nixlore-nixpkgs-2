From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 00:16:58 +0000
Message-ID: <170346.rc858119042@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r858119042
X-GitHub-Login: SuperSandro2000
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

That wouldn't work with something like ``xattr>=0.4;sys_platform!='win32'`` or ``ipaddress>=1.0.16;python_version<'3.3'``?
