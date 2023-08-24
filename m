From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation 17 does not start under (X)Wayland
Date: Thu, 24 Aug 2023 16:58:03 +0000
Message-ID: <250944.c1692083038@nixpkgs.nixlore.dev>
In-Reply-To: <250944@nixpkgs.nixlore.dev>
References: <250944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250944#issuecomment-1692083038
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @deinferno, thanks for replying.
No, I did not patch anything, everything relevant is in the snippet apart from setting up Hyprland with Xwayland.

Here is the full log.
[vmware-strace.log](https://github.com/NixOS/nixpkgs/files/12431653/vmware-strace.log)

Attempting to load it now results in an interesting message in the last few system calls:
```
write(10, "2023-08-24T16:23:39.616Z Wa(03) vmui Gtk: cannot open display: :0\n", 66) = 66
```

Which makes no sense to me. `xterm` and other X-only applications start just fine with Xwayland.
I unset `WAYLAND_DISPLAY ` and other variables related to wayland to ensure no partial wayland support causes these issues.

So it does seem to be related to (X)wayland, though not using the native libraries might be a plausible cause?

Do you know where `libnfc-types.so` and `diskLibWrapper.so` come from? And if `libvmblock-fuse.so ` and `libvmware-vmblock-fuse.so` are the same?
