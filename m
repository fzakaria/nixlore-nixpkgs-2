From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: 7.0.0 -> 7.7.0
Date: Tue, 20 Jul 2021 21:54:54 +0000
Message-ID: <130805.c883732652@nixpkgs.nixlore.dev>
In-Reply-To: <130805@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805#issuecomment-883732652
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me, nixos x86_64:
```
Running custom install script '/build/libvirt/scripts/meson-python.sh /nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/bin/python3 /build/libvirt/scripts/meson-install-symlink.py /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/qemu/networks/autostart ../default.xml default.xml'
Running custom install script '/build/libvirt/scripts/meson-python.sh /nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/bin/python3 /build/libvirt/scripts/meson-install-dirs.py /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/libvirt /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/lockd /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/lockd/files /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/lockd /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/network /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/dnsmasq /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/network /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/lxc /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/lxc /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/libvirt/lxc /var/lib/libvirt/ch /run/libvirt/ch /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/cache/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/swtpm /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/qemu/swtpm /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/swtpm/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/cache/libvirt /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/images /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/filesystems /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/boot'
--- stdout ---

--- stderr ---
Traceback (most recent call last):
  File "/build/libvirt/scripts/meson-install-dirs.py", line 9, in <module>
    os.makedirs(os.path.join(destdir, dirname.strip(os.sep)), exist_ok=True)
  File "/nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/lib/python3.8/os.py", line 223, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/var'

  FAILED: install script '/build/libvirt/scripts/meson-python.sh /nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/bin/python3 /build/libvirt/scripts/meson-install-dirs.py /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/libvirt /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/lockd /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/lockd/files /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/lockd /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/network /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/dnsmasq /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/network /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/lxc /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/lxc /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/libvirt/lxc /var/lib/libvirt/ch /run/libvirt/ch /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/cache/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/swtpm /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/run/libvirt/qemu/swtpm /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/log/swtpm/libvirt/qemu /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/cache/libvirt /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/images /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/filesystems /nix/store/hkbxlwlpb7scl87fwalynx9cwxicrnwa-libvirt-7.5.0/var/lib/libvirt/boot' exit code 1, stopped
  FAILED: meson-install
  /nix/store/2ivahgplffg59pgkm1vfkiwp91gqhg3r-meson-0.57.1/bin/meson install --no-rebuild
  ninja: build stopped: subcommand failed.
```
