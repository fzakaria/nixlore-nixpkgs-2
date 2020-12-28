From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Mon, 28 Dec 2020 16:28:02 +0000
Message-ID: <106988.c751774636@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-751774636
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qemu_test` fails to build for me:

```
reading sources... [  8%] bitmaps
reading sources... [ 16%] dbus
reading sources... [ 25%] dbus-vmstate
reading sources... [ 33%] index
reading sources... [ 41%] live-block-operations
reading sources... [ 50%] pr-helper
reading sources... [ 58%] qemu-ga
reading sources... [ 66%] qemu-ga-ref
reading sources... [ 75%] qemu-qmp-ref
reading sources... [ 83%] vhost-user
reading sources... [ 91%] vhost-user-gpu
reading sources... [100%] vhost-vdpa

looking for now-outdated files... none found
pickling environment... done
checking consistency... done
writing... qemu-ga.8 { } qemu-ga-ref.7 { } qemu-qmp-ref.7 { } done
build succeeded.

The manual pages are in docs.
glibPreInstallPhase
installing
install flags: install
[2/3] Installing files.sion.h with a meson_exe.py custom command
Installing subdir /build/qemu-5.2.0/qga/run to /var/run
Traceback (most recent call last):
  File "/build/qemu-5.2.0/meson/mesonbuild/mesonmain.py", line 140, in run
    return options.run_func(options)
  File "/build/qemu-5.2.0/meson/mesonbuild/minstall.py", line 544, in run
    installer.do_install(datafilename)
  File "/build/qemu-5.2.0/meson/mesonbuild/minstall.py", line 361, in do_install
    self.install_subdirs(d) # Must be first, because it needs to delete the old subtree.
  File "/build/qemu-5.2.0/meson/mesonbuild/minstall.py", line 387, in install_subdirs
    d.dirmaker.makedirs(full_dst_dir, exist_ok=True)
  File "/build/qemu-5.2.0/meson/mesonbuild/minstall.py", line 60, in makedirs
    os.makedirs(path, exist_ok=exist_ok)
  File "/nix/store/sqcfddc7pr0pj3ckqgq5c8jjqzacj3ac-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/sqcfddc7pr0pj3ckqgq5c8jjqzacj3ac-python3-3.8.6/lib/python3.8/os.py", line 223, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/var'
FAILED: meson-install
/nix/store/sqcfddc7pr0pj3ckqgq5c8jjqzacj3ac-python3-3.8.6/bin/python3 /build/qemu-5.2.0/meson/meson.py install --no-rebuild
ninja: build stopped: subcommand failed.
builder for '/nix/store/0jlw9qyvw59yax1qkn34z0bjms00s542-qemu-host-cpu-only-for-vm-tests-5.2.0.drv' failed with exit code 1
```

Same for `qemu_kvm` and `qemu`.

Did you build this with an enabled sandbox?
