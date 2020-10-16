From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Fri, 16 Oct 2020 16:42:14 +0000
Message-ID: <100120.rc506594851@nixpkgs.nixlore.dev>
In-Reply-To: <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r506594851
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17911,6 +17911,10 @@ in
>  
>      cpupower = callPackage ../os-specific/linux/cpupower { };
>  
> +    cpupower-gui = python3Packages.callPackage ../os-specific/linux/cpupower/gui.nix {
> +      inherit (pkgs) meson;
> +    };
> +

does the application need to be exported as a kernel module?
```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-100120-4/nixpkgs -qaP --xml --out-path --show-trace --meta
18 packages added:
linuxPackages_latest_xen_dom0.cpupower-gui (init at 0.9.1) linuxPackages_4_4.cpupower-gui (init at 0.9.1) linuxPackages_testing_bcachefs.cpupower-gui (init at 0.9.1) linuxPackages_xen_dom0.cpupower-gui (init at 0.9.1) linuxPackages_4_14.cpupower-gui (init at 0.9.1) linuxPackages_5_8.cpupower-gui (init at 0.9.1) linuxPackages_4_9.cpupower-gui (init at 0.9.1) linuxPackages_zen.cpupower-gui (init at 0.9.1) linuxPackages.cpupower-gui (init at 0.9.1) linuxPackages_hardkernel_4_14.cpupower-gui (init at 0.9.1) linuxPackages_xen_dom0_hardened.cpupower-gui (init at 0.9.1) linuxPackages-libre.cpupower-gui (init at 0.9.1) linuxPackages_latest_xen_dom0_hardened.cpupower-gui (init at 0.9.1) linuxPackages_hardened.cpupower-gui (init at 0.9.1) linuxPackages_latest-libre.cpupower-gui (init at 0.9.1) linuxPackages_5_9.cpupower-gui (init at 0.9.1) linuxPackages_4_19.cpupower-gui (init at 0.9.1) linuxPackages_latest_hardened.cpupower-gui (init at 0.9.1)
```

I think this could live outside modules as just a gui application.
