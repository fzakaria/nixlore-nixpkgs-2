From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-tools (missing dependency)
Date: Fri, 17 Mar 2023 07:25:56 +0000
Message-ID: <220782.c1473290292@nixpkgs.nixlore.dev>
In-Reply-To: <220782@nixpkgs.nixlore.dev>
References: <220782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220782#issuecomment-1473290292
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres well, sadly no change.
```
> sudo nix-channel --list
nixos https://nixos.org/channels/nixos-22.11

> sudo nix-channel --update -v
unpacking channels...

> nix-shell -p alsa-tools
[nix-shell:~]$ hwmixvolume 
/usr/bin/env: ‘python’: No such file or directory

[nix-shell:~]$ /usr/bin/env python
/usr/bin/env: ‘python’: No such file or directory

[nix-shell:~]$ whereis python
python:

[nix-shell:~]$ whereis hwmixvolume
hwmixvolume: /nix/store/6v6z5ibqq3znzz2sff0qi6px1shdz7k0-alsa-tools-1.2.5/bin/hwmixvolume /nix/store/d41v4aznn6471flnjj6jwrhsvhkzb2s4-system-path/bin/hwmixvolume

[nix-shell:~]$ head -n 5  $(whereis hwmixvolume)
head: cannot open 'hwmixvolume:' for reading: No such file or directory
==> /nix/store/6v6z5ibqq3znzz2sff0qi6px1shdz7k0-alsa-tools-1.2.5/bin/hwmixvolume <==
#!/usr/bin/env python

# hwmixvolume - ALSA hardware mixer volume control applet
# Copyright (c) 2009-2010 Clemens Ladisch
# Copyright (c) 2018 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>

==> /nix/store/d41v4aznn6471flnjj6jwrhsvhkzb2s4-system-path/bin/hwmixvolume <==
#!/usr/bin/env python

# hwmixvolume - ALSA hardware mixer volume control applet
# Copyright (c) 2009-2010 Clemens Ladisch
# Copyright (c) 2018 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>
```
Thanks!
