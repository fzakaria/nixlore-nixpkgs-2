From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 09:17:22 +0000
Message-ID: <170813.rc861632876@nixpkgs.nixlore.dev>
In-Reply-To: <170813@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861632876
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh
> @@ -0,0 +1,82 @@
> [...]
> +    fi
> +
> +}
> +
> +wheelDepsVersionsHook() {
> +    pushd dist
> +
> +    local -r package="$pname-$version"

Do we still need to fallback to `name` attribute?

The reason I am not using the `name` attribute directly here is because in `pythonPackages` the name attribute will be prefixed with the interpreter (e.g. `python3Packages.abc` will be `python-3.9-abc`). However top-level Python applications have their `name` attribute correctly (e.g.: without interpreter prefix).

I don't think this will be an issue because this will only be used by either new or maintained packages, so in the rare case that we still have some package having only the `name` attribute this would be a good reason to migrate to the new format.
