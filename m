From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia udev process fails
Date: Sat, 02 Jul 2022 23:23:13 +0000
Message-ID: <165719.c1172977510@nixpkgs.nixlore.dev>
In-Reply-To: <165719@nixpkgs.nixlore.dev>
References: <165719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165719#issuecomment-1172977510
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot use the HDMI port on my laptop either. Last time I tried I was on different hardware, but it worked then and my machine (about 3 months ago) was almost the same hardware, just the smaller screen version. On unstable but I tried reverting to 22.05 to see if it would help; no dice. Either way, I get this in my log over and over again, and my system becomes laggy until I unplug the cable:
```
Jul 02 16:20:42 triton systemd-udevd[47004]: card1: Process '/nix/store/j9rc786ylq8cid4zgcn6idknilkbd4ax-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0 c 195 0' failed with exit code 1.
Jul 02 16:20:43 triton kernel: [drm:nv_drm_gem_export_nvkms_memory_ioctl [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Failed to lookup NVKMS gem object for export: 0x00000001
```

Does anyone have a lead on this? Is this something we need to address or is it a driver issue? I didn't see anyone else post the kernel error, but at least in my case it seems to possibly indicate a driver and/or kernel issue. 

However, the weird thing is, when GDM first loads up the HDMI screen _does_ work, but then stops working as soon as I log in. If I disable GDM all together then it never works, not even in the linux virtual terminal, this leads me to believe that it might actually be something we need to fix. Also, if I run the `mknod` command from the log manually I get `mknod: /dev/nvidia0: File exists`.

I may try some older NixOS releases just to see if they might work, I'll report back if so.

*edit*
21.11 didn't work either (same `mknod` message in log), which is really strange since I used to used my HDMI cable all the time back then (albeit on other hardware)
