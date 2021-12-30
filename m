From: "floyza" <floyza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild failed with systemd-boot
Date: Thu, 30 Dec 2021 18:26:50 +0000
Message-ID: <151177.c1003137434@nixpkgs.nixlore.dev>
In-Reply-To: <151177@nixpkgs.nixlore.dev>
References: <151177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151177#issuecomment-1003137434
X-GitHub-Login: floyza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue. I also use systemd-boot and flakes.
I was rebuilding my configuration multiple times with only minor changes, changing some settings in my foot and zsh home-manager configuration, when I got this error.

I did not reboot between rebuilds, or update flake.lock between rebuilds.

The error message I get is very similar, but I'll put it here:
```
Traceback (most recent call last):
  File "/nix/store/4d48b4f5vhskn9qrnd13mpcygpcjh0h4-systemd-boot", line 278, in main
    write_entry(*gen, machine_id)
  File "/nix/store/4d48b4f5vhskn9qrnd13mpcygpcjh0h4-systemd-boot", line 116, in write_entry
    kernel = copy_from_profile(profile, generation, specialisation, "kernel")
  File "/nix/store/4d48b4f5vhskn9qrnd13mpcygpcjh0h4-systemd-boot", line 90, in copy_from_profile
    copy_if_not_exists(store_file_path, "/boot%s" % (efi_file_path))
  File "/nix/store/4d48b4f5vhskn9qrnd13mpcygpcjh0h4-systemd-boot", line 25, in copy_if_not_exists
    shutil.copyfile(source, dest)
  File "/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/lib/python3.9/shutil.py", line 264, in copyfile
    with open(src, 'rb') as fsrc:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/blgb8g5vxsgcwda36k4khy5sqga8amv0-emacs-27.2/kernel'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/4d48b4f5vhskn9qrnd13mpcygpcjh0h4-systemd-boot", line 314, in <module>
    main()
  File "/nix/store/4d48b4f5vhskn9qrnd13mpcygpcjh0h4-systemd-boot", line 284, in main
    print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
UnboundLocalError: local variable 'profile' referenced before assignment
warning: error(s) occurred while switching to the new configuration
```
Using grub instead of systemd-boot works, but I get `skipping corrupt system profile entry ‘/nix/var/nix/profiles/system-237-link’`, which seems like the problem.

Like the above, I use flakes, so my nixos channel doesn't matter.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-21.11pre330462.2fa862644fc"`
 - channels(gavin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
