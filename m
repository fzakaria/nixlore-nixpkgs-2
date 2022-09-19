From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Mon, 19 Sep 2022 06:06:27 +0000
Message-ID: <191724.rc973886523@nixpkgs.nixlore.dev>
In-Reply-To: <191724.patch.0bea4a194f71@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev> <191724.patch.0bea4a194f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#discussion_r973886523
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

Please add quotes around variables that aren't meant to be word split.
