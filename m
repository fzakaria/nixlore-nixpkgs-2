From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Sat, 06 Aug 2022 21:29:32 +0000
Message-ID: <181512.rc939577244@nixpkgs.nixlore.dev>
In-Reply-To: <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.patch.c3c0fa05fbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r939577244
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -0,0 +1,249 @@
> [...]
> +    patch_specified=false
> +    if [[ "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}\.[0-9]{1,}$ ]]; then
> +        patch_specified=true
> +    elif [[ ! "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}$ ]]; then
> +        continue
> +    fi
> +
> +    major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")

A comment here would be nice as well.
