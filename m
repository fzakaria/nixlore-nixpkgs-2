From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: use absolute path for `dlopen()` gtk libraries
Date: Sun, 01 Aug 2021 23:28:00 +0000
Message-ID: <132183.rc680581940@nixpkgs.nixlore.dev>
In-Reply-To: <132183.rc680470242@nixpkgs.nixlore.dev>
References: <132183@nixpkgs.nixlore.dev> <132183.rc680470242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132183#discussion_r680581940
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

`gtk3` and `gdk-pixbuf` are not even in RPATH of `$out/bin/chromium` (`glib` is)
Perhaps, `patchelf` will fix it too
