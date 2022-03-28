From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Switch to ManagerEnvironment=
Date: Mon, 28 Mar 2022 16:00:23 +0000
Message-ID: <165453.rc836593926@nixpkgs.nixlore.dev>
In-Reply-To: <165453.rc836299385@nixpkgs.nixlore.dev>
References: <165453@nixpkgs.nixlore.dev> <165453.rc836299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165453#discussion_r836593926
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -167,10 +167,6 @@ exec 1>&$logOutFd 2>&$logErrFd
>  exec {logOutFd}>&- {logErrFd}>&-
>  
>  
> -# Start systemd.
> +# Start systemd in a clean environment.
>  echo "starting systemd..."
> -
> -PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \

What should the comment say? "Sets $PATH for systemd"? I have really no idea what the point is here
