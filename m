From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Wed, 09 Feb 2022 00:45:24 +0000
Message-ID: <94055.c1033209669@nixpkgs.nixlore.dev>
In-Reply-To: <94055@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#issuecomment-1033209669
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried it in a GNOME VM
>
> ```diff
> --- a/nixos/modules/services/x11/desktop-managers/gnome.nix
> +++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -532,9 +532,6 @@ in
>              simple-scan
>              totem
>              yelp
> -          ] ++ lib.optionals config.services.flatpak.enable [
> -            # Since PackageKit Nix support is not there yet,
> -            # only install gnome-software if flatpak is enabled.
>              gnome-software
>            ])
>            config.environment.gnome.excludePackages;
> ```
>
> and got a crash on startup (probably triggered by GNOME Software):
>
> ```
> Feb 08 23:54:14 nixos PackageKit[1643]: uid 1000 is trying to obtain org.freedesktop.packagekit.system-sources-refresh auth (only_trusted:0)
> Feb 08 23:54:14 nixos PackageKit[1643]: uid 1000 obtained auth for org.freedesktop.packagekit.system-sources-refresh
> Feb 08 23:54:14 nixos packagekitd[1643]: **
> Feb 08 23:54:14 nixos packagekitd[1643]: PackageKit-Nix:ERROR:../backends/nix/pk-backend-nix.cc:244:void nix_search_thread(PkBackendJob*, GVariant*, gpointer): code should not be reached
> Feb 08 23:54:14 nixos packagekitd[1643]: Bail out! PackageKit-Nix:ERROR:../backends/nix/pk-backend-nix.cc:244:void nix_search_thread(PkBackendJob*, GVariant*, gpointer): code should not be reached
> Feb 08 23:54:14 nixos systemd[1]: Started Process Core Dump (PID 1702/UID 0).
> ```
>
>  ```
> #0  __GI_raise (sig=sig@entry=6) at ../sysdeps/unix/sysv/linux/raise.c:49
> #1  0x00007f0e4394c533 in __GI_abort () at abort.c:79
> #2  0x00007f0e43fc7ddc in g_assertion_message (domain=<optimized out>, file=0x7f0e419940f0 "../backends/nix/pk-backend-nix.cc", line=<optimized out>, func=<optimized out>, message=<optimized out>)
>     at ../glib/gtestutils.c:3223
> #3  0x00007f0e44026f3b in g_assertion_message_expr (domain=domain@entry=0x7f0e41994125 "PackageKit-Nix", file=file@entry=0x7f0e419940f0 "../backends/nix/pk-backend-nix.cc", line=line@entry=244, 
>     func=func@entry=0x7f0e419940b0 "void nix_search_thread(PkBackendJob*, GVariant*, gpointer)", expr=expr@entry=0x0) at ../glib/gtestutils.c:3249
> #4  0x00007f0e419718df in nix_search_thread (job=<optimized out>, params=0x16930a0, p=<optimized out>) at ../backends/nix/pk-backend-nix.cc:244
> #5  0x00007f0e41971a0f in nix_refresh_thread (job=0x168a480, params=<optimized out>, p=<optimized out>) at ../backends/nix/pk-backend-nix.cc:438
> #6  0x000000000042350a in pk_backend_job_thread_setup (thread_data=0x15748c0) at ../src/pk-backend-job.c:724
> #7  0x00007f0e44027e0d in g_thread_proxy (data=0x157e460) at ../glib/gthread.c:827
> #8  0x00007f0e43b04d40 in start_thread (arg=0x7f0e1aec2640) at pthread_create.c:481
> #9  0x00007f0e43a2203f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
> ```
>
> We might want to add `separateDebugInfo = true;` to make debugging easier.

That was a bug in my packagekit code - there's an assert that we don't want : https://github.com/PackageKit/PackageKit/blob/main/backends/nix/pk-backend-nix.cc#L244

Should be fixed !
