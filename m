From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7.3.3 -> 7.4
Date: Fri, 11 Feb 2022 12:54:15 +0000
Message-ID: <159226.rc804621785@nixpkgs.nixlore.dev>
In-Reply-To: <159226.patch.555e71335641@nixpkgs.nixlore.dev>
References: <159226@nixpkgs.nixlore.dev> <159226.patch.555e71335641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159226#discussion_r804621785
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/update.sh b/pkgs/development/tools/build-managers/gradle/update.sh
> @@ -35,22 +35,32 @@ do
>  
>      f="gradle-${v}-spec.nix"
>  
> -    if [ -f "$f" ]
> +    if [ "$1" != "" ] && [ "$1" != "$v" ]

```suggestion
    if [[ -n "$1" && "$1" != "$v" ]]
```
