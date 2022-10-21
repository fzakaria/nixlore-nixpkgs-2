From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Fri, 21 Oct 2022 15:39:30 +0000
Message-ID: <196817.c1287136026@nixpkgs.nixlore.dev>
In-Reply-To: <196817@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#issuecomment-1287136026
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `libyaml` is already part of `pyyaml`.
> 
>     * `libusb` you can see that it's added to `steam-run`.
> 
>     * `ffmpeg` is already part of `steam-run`.
> 
> 
> The remaining ones are:
> 
>     * I'm not really sure that `faudio` is needed, since it's installed as a Wine dependency by itself? Looking at the issues, it seems that one of the apps that require `faudio` is Ubisoft Connect, which seems to work fine.
> 
>     * Isn't `openldap` a module that needs to be enabled? Also, can't find anything searching through the issues.
Since wine 7.0 faudio is bundled in the source tree by default, but this is optional. 
So any older build or any build that explicitly requires external faudio might still need it.
Openldap is required by some applications: https://wiki.winehq.org/Building_Wine
But on a second thought I have just noticed that they don't even bother to include them in the official flatpak, so I think we can just not include them.
> These three dependencies (`gamescope`, `mangohud` and `vmtouch`) are optional, and works fine if installed through `environment.systemPackages`. Tell me if it'd be better to be included or optional.

I think that they can be kept by default if they don't increase the closure size too much.
