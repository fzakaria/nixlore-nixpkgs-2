From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Mon, 19 Sep 2022 17:26:52 +0000
Message-ID: <191724.rc974502567@nixpkgs.nixlore.dev>
In-Reply-To: <191724.rc973886523@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev> <191724.rc973886523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#discussion_r974502567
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

I know lots of things will break if store paths have space in them, but I think for correctness the `$1` passed to grep should also be quoted.
