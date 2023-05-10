From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 00:02:42 +0000
Message-ID: <230832.rc1189231887@nixpkgs.nixlore.dev>
In-Reply-To: <230832.rc1188637715@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.rc1188637715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189231887
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -32,6 +55,10 @@ buildFHSEnv rec {
> [...]
>  
>    runScript = writeScript "${name}-wrapper" ''
> -    exec $@
> +    if [ -d /run/opengl-driver/etc/OpenCL/vendors ]; then
> +      exec ${bubblewrap}/bin/bwrap --dev-bind / / --bind /run/opengl-driver/etc/OpenCL/vendors $(realpath /etc/OpenCL)/vendors $@
> +    else
> +      exec $@
> +    fi

bwrap here is only needed to bind OpenCL/vendors to the ones in running system. 

I just did not find another way to do it, since it cannot be done during build. Do you have suggestions?

So with `buildFHSEnvChroot` and this one bwrap there are no nested bwraps, right?

as for why `buildFHSEnv` does not work - i seem to have figured it out. the reason is that it has `--die-with-parent` option passed to bwrap, and houdini loves to spawn processes in bg. Even by default it forks and exits shortly after start, which leads to bwrap parent process exiting and sending SIGKILL to houdini. Also it spawns hserver process that is meant to be accessed by multiple houdini instances, ~~but having `--unshare-pid` option makes houdini fail to find it if starting several instances in parallel, which leads to licensing errors~~. Having hserver being killed with SIGKILL by bwrap on houdini exit leads to license that hserver borrows not being returned to sesinetd - that leads to having to wait for a several minutes timeout until sesinetd realizes that license borrower is not responding and resets the licenses. Long story short - i think it's doable to switch to `buildFHSEnv`, but i'd stick with the Chroot one for now, as it behaves in a more expected way.
