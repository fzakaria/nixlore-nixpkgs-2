From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Sun, 18 Sep 2022 14:40:09 +0000
Message-ID: <191724.rc973731491@nixpkgs.nixlore.dev>
In-Reply-To: <191724.rc973666848@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev> <191724.rc973666848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#discussion_r973731491
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -69,10 +69,12 @@ ccWrapper_addCVars () {
>      getHostRoleEnvHook
>  
>      if [ -d "$1/include" ]; then
> +        (! echo $NIX_CFLAGS_COMPILE | grep $1 > /dev/null) &&

I _think_ the code _appends_ new paths, which means adding duplicates doesn't change the search order. Which means not adding the duplicates doesn't change the search order either.

But it would be good to have it verified / confirmed.
