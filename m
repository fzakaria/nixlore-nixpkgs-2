From: "dmizelle" <dmizelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Sat, 11 Nov 2023 23:17:12 +0000
Message-ID: <238101.c1806941097@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1806941097
X-GitHub-Login: dmizelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this today and I'm not really sure that what I found is related to what other people were seeing. Here's my troubleshooting steps and what I did to fix it.

## How I Fixed It
I ran Steam from the terminal and saw that nothing appeared besides these lines repeating:

```
steamwebhelper.sh[209006]: Runtime for steamwebhelper: defaulting to /home/devon/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[209006]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
steamwebhelper.sh[209190]: Runtime for steamwebhelper: defaulting to /home/devon/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[209190]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
steamwebhelper.sh[209376]: Runtime for steamwebhelper: defaulting to /home/devon/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[209376]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()

```

Saw the following in one of the Steam logs that @PedroHLC mentioned:

```
$ tail -f ~/.steam/root/logs/steamwebhelper.log
[1111/154330.691524:WARNING:gpu_process_host.cc(1256)] The GPU process has crashed 2 time(s)
[1111/154330.692974:INFO:crash_reporting.cc(271)] Crash reporting enabled for process: gpu-process
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id:
[1111/154330.999616:WARNING:gpu_process_host.cc(1256)] The GPU process has crashed 3 time(s)
[1111/154331.001181:INFO:crash_reporting.cc(271)] Crash reporting enabled for process: gpu-process
[1111/154331.011927:WARNING:gpu_process_host.cc(984)] Reinitialized the GPU process after a crash. The reported initialization time was 10 ms
/home/devon/.local/share/Steam/ubuntu12_64/steamwebhelper: /home/devon/.local/share/Steam/ubuntu12_64/steam-runtime-heavy/lib/x86_64-linux-gnu/libselinux.so.1: no version information available (required by /lib64/libgio-2.0.so.0)
[1111/154331.056497:WARNING:crash_reporting.cc(287)] Failed to set crash key: UserID with value: 0
[1111/154331.056546:WARNING:crash_reporting.cc(287)] Failed to set crash key: BuildID with value: 1698777785
[1111/154331.056549:WARNING:crash_reporting.cc(287)] Failed to set crash key: SteamUniverse with value: Public
[1111/154331.056552:WARNING:crash_reporting.cc(287)] Failed to set crash key: Vendor with value: Valve
[1111/154331.056555:WARNING:crash_reporting.cc(287)] Failed to set crash key: Platform with value: Linux
[1111/154331.057277:INFO:crash_reporting.cc(248)] Crash reporting enabled for process: utility
[1111/154331.212749:INFO:crash_reporting.cc(271)] Crash reporting enabled for process: renderer
Cannot upload crash dump: cannot exec /usr/bin/wget

Unexpected crash report id length
Failed to get crash dump id.
Report Id:
```

Ending up pondering the orb for a bit and then decided to check `dmesg` to see any reports of segfaulting:

```
$ sudo dmesg -T | tail -n 5
[Sat Nov 11 15:46:05 2023] traps: steamwebhelper[211571] general protection fault ip:7f6bc2f63582 sp:7ffc3e862030 error:0 in libglapi.so.0.0.0[7f6bc2f56000+e000]
[Sat Nov 11 15:46:15 2023] traps: steamwebhelper[211697] general protection fault ip:7f97e65aa582 sp:7ffeeb88a550 error:0 in libglapi.so.0.0.0[7f97e659d000+e000]
[Sat Nov 11 15:46:15 2023] traps: steamwebhelper[211715] general protection fault ip:7f97e65aa582 sp:7ffeeb88a550 error:0 in libglapi.so.0.0.0[7f97e659d000+e000]
[Sat Nov 11 15:46:15 2023] traps: steamwebhelper[211735] general protection fault ip:7f97e65aa582 sp:7ffeeb88a550 error:0 in libglapi.so.0.0.0[7f97e659d000+e000]
[Sat Nov 11 15:46:17 2023] traps: steamwebhelper[211658] general protection fault ip:7f45a289e582 sp:7ffc9f62cf70 error:0 in libglapi.so.0.0.0[7f45a2891000+e000]
```

Got me thinking what package provides `libglapi.so.0.0.0`:

```
$ nix-locate libglapi.so.0.0.0 | grep -v '^('
driversi686Linux.mesa.out                       232,836 x /nix/store/kx3dn4gaxz18my9xyj4bpjwzfii3jfws-mesa-22.0.4/lib/libglapi.so.0.0.0
mesa_drivers.out                                317,064 x /nix/store/s4v469a3m7076hcjbwgh6vyy4dinba8h-mesa-22.0.4/lib/libglapi.so.0.0.0
```

Seeing this line in the rebuilding of my `nixosConfiguration` also made me suspect as well:

```
steam-usr-target> warning: collision between `/nix/store/x17mgkzay4g3p4rv2air688nrnbwfnwh-mesa-2cf031/lib/libglapi.so' and `/nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9/lib/libglapi.so'
steam-run-usr-target> warning: collision between `/nix/store/x17mgkzay4g3p4rv2air688nrnbwfnwh-mesa-2cf031/lib/libglapi.so' and `/nix/store/7wxw1dkd6pn6wd5zidd8096m6fknacrg-mesa-23.1.9/lib/libglapi.so'
```

Realized that I was using [`chaotic-cx/nyx`](https://github.com/chaotic-cx/nyx) to give myself `mesa-git` to fix a _very specific issue for a game_. Found [this comment that recommends changing the method as to which it is patched in](https://github.com/chaotic-cx/nyx/issues/260#issuecomment-1678919437) as a troubleshooting step. So I set the following:

```nix
  chaotic = {
    mesa-git = {
      enable = true;
      fallbackSpecialisation = false;
      method = "replaceRuntimeDependencies";
    };
  };
```

Rebuilt my system with `--impure` (which I want to avoid, but I guess that's what I get for using the bleeding edge):

```
sudo nixos-rebuild switch --flake '.#dionysus' -L --verbose --impure
```

**Now steam runs fine from the terminal and I'm able to log in.**

## Rambling

It kind of got me thinking: since it started working once I forced (I guess that's what the `method` option does) `mesa-git` to be used, is there some weirdness going on with multiple versions of `mesa` lying around?

I tried to use `nix-tree` to do some spelunking and noticed this message:

```
trace: replace-dependency.nix: Derivation /nix/store/cj5xwz6m6f73hm054dlz30dq5nxfqsc0-nixos-system-dionysus-23.11.20231104.85f1ba3 does not depend on /nix/store/jx2hkgk3ydlvr6qv5d7wwjcahll19vf2-mesa-23.1.9
```

Anyways, searching for `mesa` with `nix-tree` gave me the following. Sorry, its messy as its a TUI program so I'm snipping some menu stuff:

```
mesa|                  
───────────────────────
mesa-23.1.9-drivers    
mesa-23.1.9-osmesa     
mesa-23.1.9-drivers.drv
mesa-2cf031.drv        
mesa-23.1.9            
mesa-2cf031-drivers    
mesa-2cf031-drivers    
mesa-2cf031            
mesa-2cf031            
mesa-23.1.9-osmesa.drv 
```

One _could_ force usage of the `chaotic-cx/nyx` packages across the derivation/system by setting something like:

```
  nixpkgs.overlays = [
    (
      _: prev: {
        mesa = prev.mesa_git;
        mesa32 = prev.mesa32_git;
      }
    )
  ];
```

This would cause quite a number of packages to be rebuilt though.

I did try and set the following, but it didn't end up fixing Steam not launching.

```
hardware.opengl = {
  package = pkgs.mesa_git.drivers;
  package32 = pkgs.mesa32_git.drivers;
};
```

I would say, if you are running into the above problems, try and see if you are pulling multiple versions of `mesa` and `mesa32` in by using something like nix-tree. Maybe you have different versions of `nixpkgs` for various flake inputs?
