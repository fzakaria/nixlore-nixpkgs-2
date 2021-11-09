From: "vasishath" <vasishath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Tue, 09 Nov 2021 03:50:26 +0000
Message-ID: <98942.c963791690@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-963791690
X-GitHub-Login: vasishath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't know if it's related, but I have faced this issue on my laptop as well. The reason was that the X server started up way too fast before the nvidia GPU was even ready. I fixed it by following [this](https://wiki.archlinux.org/title/NVIDIA/Troubleshooting#Xorg_fails_during_boot,_but_otherwise_starts_fine) article on ArchWiki which adds a systemd service which makes the login manager wait for nvidia GPU to be ready.
> 
> Interesting... It may be necessary to add in the NVIDIA module as well.
> 
> To confirm:
> 
> * Are you using GDM?
> * Did you add udev rules manually too?

No I am using SDDM. It worked fine on GDM since it runs on Wayland and by the time u login to the desktop, the GPU is ready anyway.

And yes I added these rules manually.
