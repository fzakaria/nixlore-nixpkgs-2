From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Tue, 04 Jan 2022 01:00:41 +0000
Message-ID: <152936.rc777773326@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777773326
X-GitHub-Login: abbradar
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

I really don't think avoiding submodules here is a good idea. This would tremendously increase complexity of package and burden of maintaining it, IMHO without any added benefits. Maybe I miss something here?
