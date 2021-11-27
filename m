From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd (pid 1) segfault on nixos-rebuild switch on nixos-unstable, perhaps unmountable mountpoint related?
Date: Sat, 27 Nov 2021 06:47:09 +0000
Message-ID: <147103.c980512941@nixpkgs.nixlore.dev>
In-Reply-To: <147103@nixpkgs.nixlore.dev>
References: <147103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147103#issuecomment-980512941
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The precise use-case I was in isn't very likely (dvd ejected but still mounted and busy, causing sr0.device to be inactive -> want to unmount the mount point -> can't because busy -> crash when logging it couldn't) but my understanding is there could be other such crashes if a service can't be stopped for some reason. I'd say that's fairly rare on server loads, but could happen for desktop/laptop cases with similar busy mountpoints on usb disks.

The risk is just much bigger when switching configuration because it if happens when sshd isn't running like in my case remote access is lost; when I worked on reproducing it later a crash mid-usage leaves all the services running etc (pid1 basically just becomes non-responsives), so the system can be recovered in general... It can certainly wait for their tag at this point.
