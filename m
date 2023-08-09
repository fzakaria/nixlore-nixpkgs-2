From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-settings` app won't launch
Date: Wed, 09 Aug 2023 15:55:39 +0000
Message-ID: <248119.c1671684262@nixpkgs.nixlore.dev>
In-Reply-To: <248119@nixpkgs.nixlore.dev>
References: <248119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248119#issuecomment-1671684262
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae here's the output for `bt`:
```sh
(gdb) bt
#0  0x00007ffff7c08adc in __pthread_kill_implementation ()
   from /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6
#1  0x00007ffff7bb9cb6 in raise ()
   from /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6
#2  0x00007ffff7ba38ba in abort ()
   from /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6
#3  0x00007ffff7b34b5f in wl_abort ()
#4  0x00007ffff7b33948 in wl_closure_invoke ()
   from /nix/store/vcsb019z7yvj20k5gpdxxf2s8qzamy71-wayland-1.22.0/lib/libwayland-client.so.0
#5  0x00007ffff7b2fbc9 in dispatch_event.isra ()
   from /nix/store/vcsb019z7yvj20k5gpdxxf2s8qzamy71-wayland-1.22.0/lib/libwayland-client.so.0
#6  0x00007ffff7b31524 in wl_display_dispatch_queue_pending ()
   from /nix/store/vcsb019z7yvj20k5gpdxxf2s8qzamy71-wayland-1.22.0/lib/libwayland-client.so.0
#7  0x00007ffff7b31adf in wl_display_roundtrip_queue ()
   from /nix/store/vcsb019z7yvj20k5gpdxxf2s8qzamy71-wayland-1.22.0/lib/libwayland-client.so.0
#8  0x00007ffff7b3c43c in get_wayland_output_info ()
   from /nix/store/rlhaiyy5lwxcbr3s9jvikgai3lg6q5yr-nvidia-settings-535.86.05/lib/libnvidia-wayland-client.so.535.86.05
#9  0x000000000040b2f4 in wconn_get_wayland_output_info ()
#10 0x0000000000408d62 in main ()
(gdb) 
```
Looks like this is the exact same issue you were talking about.
