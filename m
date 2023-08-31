From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-links: also copy dll from dependencies
Date: Thu, 31 Aug 2023 18:37:39 +0000
Message-ID: <252459.rc1312057559@nixpkgs.nixlore.dev>
In-Reply-To: <252459.rc1312042647@nixpkgs.nixlore.dev>
References: <252459@nixpkgs.nixlore.dev> <252459.rc1312042647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252459#discussion_r1312057559
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
> @@ -1,45 +1,89 @@
> [...]
> +            markFileAsDone "$file"
> +            if [ ! -e "./$file" ]; then
> +                local pathsFound
> +                readarray -d '' pathsFound < <(find "${searchPaths[@]}" -name "$file" -type f -print0)
> +                if [ ${#pathsFound[@]} -eq 0 ]; then continue; fi
> +                local dllPath
> +                dllPath="${pathsFound[0]}"
> +                ln -sr "$dllPath" .

IDK how to use cygwin in nixpkgs, but this was added in https://github.com/nixos/nixpkgs/commit/dd8d0e300064e9d7d0a952c29abb4496800b59c8
