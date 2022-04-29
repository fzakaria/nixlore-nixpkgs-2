From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 09:13:07 +0000
Message-ID: <170813.rc861628170@nixpkgs.nixlore.dev>
In-Reply-To: <170813@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861628170
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh
> @@ -0,0 +1,82 @@
> [...]
> +        for dep in $relaxPythonDeps; do
> +            sed -i "$metadata_file" -r \
> +                -e "s/(Requires-Dist: $dep) \(.*\)/\1/"
> +        done
> +    fi
> +}
> +
> +wheelRemoveDepsVersions() {

`wheelRemoveDepsVersions` -> `wheelRemoveDeps` since this doesn't mess up with versions at all.
