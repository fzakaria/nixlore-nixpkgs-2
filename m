From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: use absolute path for `dlopen()` gtk libraries
Date: Sun, 01 Aug 2021 07:59:36 +0000
Message-ID: <132183.rc680470242@nixpkgs.nixlore.dev>
In-Reply-To: <132183.patch.8d08494533bf@nixpkgs.nixlore.dev>
References: <132183@nixpkgs.nixlore.dev> <132183.patch.8d08494533bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132183#discussion_r680470242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -238,6 +238,14 @@ let
>        sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
>          gpu/config/gpu_info_collector_linux.cc
> 
> +      sed -i                                -e 's,CHECK(!check || library);,CHECK(!check || library) << library_name;,'            \

So it is not enough to add those library paths to the RPATH of chromium?
If so why would this only be caused in some window managers?
RPATH is in the elf binary itself and should not be dependent on environment variables.
