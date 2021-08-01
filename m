From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: use absolute path for `dlopen()` gtk libraries
Date: Sun, 01 Aug 2021 23:15:44 +0000
Message-ID: <132183.rc680580398@nixpkgs.nixlore.dev>
In-Reply-To: <132183.rc680470242@nixpkgs.nixlore.dev>
References: <132183@nixpkgs.nixlore.dev> <132183.rc680470242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132183#discussion_r680580398
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -238,6 +238,14 @@ let
>        sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
>          gpu/config/gpu_info_collector_linux.cc
> 
> +      sed -i                                -e 's,CHECK(!check || library);,CHECK(!check || library) << library_name;,'            \

> So it is not enough to add those library paths to the RPATH of chromium?

Indeed.
adding them to `$LD_LIBRARY_PATH` does the trick, but RPATH seems not enough

> If so why would this only be caused in some window managers?

Because they do not bring `gtk3` and `gdk-pixbuf`.

> RPATH is in the elf binary itself and should not be dependent on environment variables.

Not always:
> (ELF only) If the executable file for the calling program contains a DT_RPATH tag, and does not contain a DT_RUNPATH tag, then the directories listed in the DT_RPATH tag are searched. (https://linux.die.net/man/3/dlopen)

In fact, I get crash on this `CHECK`:
https://github.com/chromium/chromium/blob/672d7d265cc72a8c056cdc7f81fe9c43d01b988d/ui/gtk/gtk_compat.cc#L43-L45
