From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 17:59:09 +0000
Message-ID: <102949.rc518251163@nixpkgs.nixlore.dev>
In-Reply-To: <102949.patch.647e8c579d7f@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.patch.647e8c579d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r518251163
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh b/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh
> @@ -0,0 +1,79 @@
> [...]
> +    # skip this hook when requested
> +    [ -z "${dontWrapApps-}" ] || return 0
> +
> +    # guard against running multiple times (e.g. due to propagation)
> +    [ -z "$wrapAppsHookHasRun" ] || return 0
> +    wrapAppsHookHasRun=1
> +
> +    local targetDirs =( "$prefix/bin" "$prefix/sbin" "$prefix/libexec"  )

Each of the hooks had a different set of `targetDirs`. I chose to consider all of them.
