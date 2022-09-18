From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Sun, 18 Sep 2022 14:14:15 +0000
Message-ID: <191724.rc973727822@nixpkgs.nixlore.dev>
In-Reply-To: <191724.rc973666848@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev> <191724.rc973666848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#discussion_r973727822
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -69,10 +69,12 @@ ccWrapper_addCVars () {
>      getHostRoleEnvHook
>  
>      if [ -d "$1/include" ]; then
> +        (! echo $NIX_CFLAGS_COMPILE | grep $1 > /dev/null) &&

For stability, sure, but I think relying (knowingly or unknowingly) on the search order is a bit hacky, and should be fixed in the packages themselves if this causes regressions. Idk.

Now how to do that, I'm not sure.
