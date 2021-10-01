From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook.sh: delete pytest bytecode after install
Date: Fri, 01 Oct 2021 19:47:01 +0000
Message-ID: <140179.rc720501209@nixpkgs.nixlore.dev>
In-Reply-To: <140179@nixpkgs.nixlore.dev>
References: <140179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140179#discussion_r720501209
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -52,6 +52,19 @@ function pytestCheckPhase() {
>      args+=" ${pytestFlagsArray[@]}"
>      eval "@pythonCheckInterpreter@ $args"
>  
> +    if [ -z "${pytestKeepBytecode-}" ]; then
> +      # By default pytest genrates it's own .pyc bytecode to overwrite

```suggestion
      # By default pytest generates it's own .pyc bytecode to overwrite
```

Minor typo.
