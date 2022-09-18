From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Sun, 18 Sep 2022 18:15:23 +0000
Message-ID: <191724.rc973757304@nixpkgs.nixlore.dev>
In-Reply-To: <191724.rc973666848@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev> <191724.rc973666848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#discussion_r973757304
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -69,10 +69,12 @@ ccWrapper_addCVars () {
>      getHostRoleEnvHook
>  
>      if [ -d "$1/include" ]; then
> +        (! echo $NIX_CFLAGS_COMPILE | grep $1 > /dev/null) &&

Yes, new paths are being append to the end. As long as the compiler searches the environment variable from start to end, it shouldn't change the detection order.
