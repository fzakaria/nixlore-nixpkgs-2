From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Thu, 15 Sep 2022 20:29:51 +0000
Message-ID: <165188.c1248582788@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1248582788
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer try just the source / sink and auto steps first:
```
xrandr --setprovideroutputsource NVIDIA-G0 modesetting && xrandr --auto
```
That, for me, makes a kind of messed-up mirror setup, I think because the framebuffer size is set the laptop screen. I couldn't move the screens around in gnome display settings or with xrandr without a crash, probably because framebuffer size had to be set manually. Taking into account your desired resolutions, the fb size would be the total area of the two screens (for me, 2560+1920x1440), then manually set the laptop display mode and position.

Tbh, all kind of black magic to me. :)
