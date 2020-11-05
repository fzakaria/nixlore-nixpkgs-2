From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 17:55:02 +0000
Message-ID: <102949.rc518248452@nixpkgs.nixlore.dev>
In-Reply-To: <102949.patch.647e8c579d7f@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.patch.647e8c579d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r518248452
X-GitHub-Login: FRidh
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

This is the Qt check I mentioned. In my opinion we should wrap scripts as well. If there are scripts or simply executables to exclude, we should consider supporting an include and exclude list.
