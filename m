From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 05 Jan 2022 19:18:52 +0000
Message-ID: <152936.rc779076414@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc777773326@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc777773326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r779076414
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,195 @@
> [...]
> +    ++ optional fdkSupport         fdk_aac
> +    ++ optional jackaudioSupport   libjack2
> +    ++ optional pulseSupport       libpulseaudio
> +    ++ optional sndioSupport       sndio
> +    ++ optional udevSupport        udev;
> +
> +  postPatch = ''
> +    # Manually prepare all our externals instead of fetching git submodules.

I've read over and over again that fetchSubmodules is best avoided, so I avoided it. 

Upsides:
* Faster build times, fetchSubmodules takes awhile!
* More easily overrideable dependencies by users

Downsides:
* Harder to maintain, but @IvarWithoutBones already made a script for updating it. Thanks Ivar!

I'm of course willing to change it to conform to best practices. We can keep the fetchSubmodles and just devendor the packages that already exist in nixpkgs.

I'd like @SuperSandro2000 's input on this, I often see them complaining about submodules.
