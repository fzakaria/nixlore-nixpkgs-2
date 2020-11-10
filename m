From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Tue, 10 Nov 2020 19:23:08 +0000
Message-ID: <103309.c724914196@nixpkgs.nixlore.dev>
In-Reply-To: <103309@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#issuecomment-724914196
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some more progress, yet still some problematic paths:
```
  PermissionError: [Errno 13] Permission denied: '/run'
  FAILED: install script '/build/libvirt/scripts/meson-python.sh /nix/store/gvkhgh813chlsvdsnxgwhv72xns08xcp-python3-3.8.6/bin/python3 /build/libvirt/scripts/meson-install-dirs.py /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/log/libvirt /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/lockd /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/lockd/files /run/libvirt/lockd /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/network /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/dnsmasq /run/libvirt/network /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/lxc /run/libvirt/lxc /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/log/libvirt/lxc /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/qemu /run/libvirt/qemu /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/cache/libvirt/qemu /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/log/libvirt/qemu /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/swtpm /run/libvirt/qemu/swtpm /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/log/swtpm/libvirt/qemu /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/cache/libvirt /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/images /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/filesystems /nix/store/4p81d8fg8xr7k20i1zccyginklylzs4m-libvirt-6.8.0/$(TMPDIR)/var/lib/libvirt/boot' exit code 1, stopped
```
networkmanager use
```
    "--sysconfdir=/etc"
    "--localstatedir=/var"
```
in its mesonFlags  so I tried to do the same, but not sure that's correct.
