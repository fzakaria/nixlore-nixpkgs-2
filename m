From: "hpoggie" <hpoggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Godot 4 crashes when attempting to run the godot-cpp demo
Date: Thu, 18 May 2023 23:31:05 +0000
Message-ID: <232716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232716
X-GitHub-Login: hpoggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to run the [godot-cpp demo](https://github.com/godotengine/godot-cpp) on NixOS, Godot spews a bunch of error messages and then crashes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone https://github.com/godotengine/godot-cpp.git`
2. `cd godot-cpp`
3. `git checkout 4.0` - otherwise the Godot versions don't match up
4. `nix-shell -p godot_4 scons gcc`
5. In the file SConstruct, add the following line at line 58: `env['ENV']['PATH'] = os.environ['PATH']`. Otherwise the project won't  build (This project assumes your path will be set up a certain way which isn't the case on NixOS)
6. `scons` - this will take a minute
7. `cd test`
8. `scons` - this will also take a minute
9. Run `godot` and open the project in `demo`
10. Observe crash

### Expected behavior
The engine opening the project without crashing.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://github.com/NixOS/nixpkgs/assets/14853228/9bc48d70-f3da-4692-a043-7a94e487f5e0)
![image](https://github.com/NixOS/nixpkgs/assets/14853228/513b3b61-98f5-413f-a54d-907792d5f942)

### Additional context
This works fine on Ubuntu 20.04 (with Godot downloaded as an AppImage) so I think it's an issue with the NixOS package, not Godot.

In `gdb godot` I noticed the following:
```
warning: Loadable section ".dynstr" outside of ELF segments
  in /nix/store/nhymig3aisvyfxpjag53jdv5c461nkxx-godot-4.0-beta3/bin/godot
```

I think what might be happening is the function it's crashing on is trying to reference a dynamic string that's inaccessible. Maybe patchelf messed this up?

### Notify maintainers

@Twey @shiryel 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.4222.6c591e7adc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(aircontrol): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232716
