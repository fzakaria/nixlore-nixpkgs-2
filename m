From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Switch to ManagerEnvironment=
Date: Mon, 28 Mar 2022 10:53:31 +0000
Message-ID: <165453.rc836299385@nixpkgs.nixlore.dev>
In-Reply-To: <165453.patch.a3e0698bf6fd@nixpkgs.nixlore.dev>
References: <165453@nixpkgs.nixlore.dev> <165453.patch.a3e0698bf6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165453#discussion_r836299385
X-GitHub-Login: flokli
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

This will remove `/run/current-system/systemd/lib/systemd` from systemd's `$PATH`.

Isn't that used to pick up some of the systemd-internal tooling?

`systemd.service` manpage, `ExecStart` section says:
```
           For each of the specified commands, the first argument must be either an absolute path to an executable or a simple file name without any slashes. Optionally,
           this filename may be prefixed with a number of special characters:
```

We do have some systemd-provided units with a non-absolute path, for example `systemctl cat systemd-tmpfiles-setup.service`. Do they fail? Or is another path baked in here?
