From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 18:11:56 +0000
Message-ID: <102949.rc518261817@nixpkgs.nixlore.dev>
In-Reply-To: <102949.rc518248452@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.rc518248452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r518261817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh b/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh
> @@ -0,0 +1,79 @@
> [...]
> +        [ -d "$targetDir" ] || continue
> +
> +        find "$targetDir" ! -type d -executable -print0 | while IFS= read -r -d '' file
> +        do
> +            # TODO: further checks
> +            # Following is done e.g. for Qt
> +            #
> +            # patchelf --print-interpreter "$file" >/dev/null 2>&1 || continue

Yup, we should wrap those too – we had issues where PyQt programs were not properly wrapped.
