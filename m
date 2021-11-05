From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Fri, 05 Nov 2021 23:48:11 +0000
Message-ID: <144811.c962282531@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-962282531
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with `/run/opengl-driver`.
```
/run/opengl-driver
❯ sudo nixos-rebuild switch
building the system configuration...
sudo: /nix/store/3fkjr5s5wgyfn618qgmxdain8mrirmr4-opengl-drivers/bin/switch-to-configuration: command not found
warning: error(s) occurred while switching to the new configuration
```
Also I don't recommend nobody to test this. It seems to have corrupted my system somewhat:
```
~
❯ sudo nixos-rebuild switch
building the system configuration...
Traceback (most recent call last):
  File "/nix/store/5svl0kwnhd9xkdp477mx8jmh82bz8ck3-systemd-boot", line 274, in <module>
    main()
  File "/nix/store/5svl0kwnhd9xkdp477mx8jmh82bz8ck3-systemd-boot", line 237, in main
    remove_old_entries(gens)
  File "/nix/store/5svl0kwnhd9xkdp477mx8jmh82bz8ck3-systemd-boot", line 156, in remove_old_entries
    known_paths.append(copy_from_profile(*gen, "kernel", True))
  File "/nix/store/5svl0kwnhd9xkdp477mx8jmh82bz8ck3-systemd-boot", line 68, in copy_from_profile
    store_file_path = profile_path(profile, generation, name)
  File "/nix/store/5svl0kwnhd9xkdp477mx8jmh82bz8ck3-systemd-boot", line 64, in profile_path
    return os.readlink("%s/%s" % (system_dir(profile, generation), name))
FileNotFoundError: [Errno 2] No such file or directory: '/nix/var/nix/profiles/system-589-link/kernel'
warning: error(s) occurred while switching to the new configuration
```
Edit: cleaning up the `nix-store` with `nix-collect-garbage -d` seems to have restored my system. Still, this is very bizarre.
