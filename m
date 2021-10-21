From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt apps are being rendered without Intel iGPU
Date: Thu, 21 Oct 2021 09:45:30 +0000
Message-ID: <142225.c948440082@nixpkgs.nixlore.dev>
In-Reply-To: <142225@nixpkgs.nixlore.dev>
References: <142225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142225#issuecomment-948440082
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers! I have tested it on KDE, Gnome and Sway, as well as on a i3 with Picom. The artifacts were no more and the GPU consumption was as expected. Well, I now experience some screen tearing with i3 in Chromium, but I have not looked into Picom further than adding a `services.picom.enable = true;` line in my config, so I think that's an irrelevant problem that is easy enough to fix.

Interestingly, both KDE and Sway changed my vdpauinfo result:
```console
[user@nixos:~]$ nix shell nixpkgs#vdpauinfo -c vdpauinfo
display: :1   screen: 0
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
Error creating VDPAU device: 1
```

I am not exactly sure why that is. Also, I assume that it would be weird for the issue to be i3-specific: maybe it is possible to reproduce it in other WMs without compositors as well. If that were the case, then I assume it's either a driver problem or an extremely weird Qt problem where it somehow depends on a compositor to be GPU-accelerated. Which I don't think is the case.

All of the relevant configs can be found in branches at https://github.com/KFearsoff/NixOS-config/
