From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:37:56 +0000
Message-ID: <94642.rc465368974@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465368974
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -84,19 +84,18 @@ patchShebangs() {
>          fi
> 
>          # Strip trailing whitespace introduced when no arguments are present
> -        newInterpreterLine="$(echo "$newPath $args" | sed 's/[[:space:]]*$//')"
> +        newInterpreterLine=$(sed 's/[[:space:]]*$//' <<< "$newPath $args")

If you want to avoid starting up a process
```suggestion
        newInterpreterLine="$newPath $args"
        newInterpreterLine=${newInterpreterLine%${newInterpreterLine##*[![:space:]]}}
```
But it may raise a few eyebrows 😉
