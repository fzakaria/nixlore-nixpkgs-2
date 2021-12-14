From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.6-0 -> 1.2.7-0
Date: Tue, 14 Dec 2021 01:51:01 +0000
Message-ID: <149497.c993079885@nixpkgs.nixlore.dev>
In-Reply-To: <149497@nixpkgs.nixlore.dev>
References: <149497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149497#issuecomment-993079885
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattchrist: It won't be possible for me to test this change on my current 21.05 nixos without cherry-picking. It appears my glibc is incompatible to that of master:
```bash
$ NIX_REDIRECTS="/etc/opt/brother/scanner/brscan5//brsanenetdevice.cfg:PWD/brsanenetdevice.cfg /etc/opt/brother/scanner/brscan5/=/home/rgauthier/dev/nixpkgs_latest/result/etc/opt/brother/scanner/brscan5/" brsaneconfig5  -d
-----------------------------
cat /etc/fstab
cat: symbol lookup error: /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
-----------------------------
sane-find-scanner
sane-find-scanner: symbol lookup error: /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
-----------------------------
ls -R -all /proc/bus/usb
ls: symbol lookup error: /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
-----------------------------
cat /proc/bus/usb/devices
cat: symbol lookup error: /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
-----------------------------
scanimage -L
scanimage: symbol lookup error: /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
-----------------------------
-----------------------------
ping
```
One thing I was able to observe tough is that the the symlink at `/etc/sane.d/dll.d/brother5.conf ` is broken / points at nothing.

Issue is with <https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix#L97>. This line should instead be: `environment.etc."sane.d/dll.d/brother5.conf".source = "${pkgs.brscan5}/etc/sane.d/dll.d/brother5.conf";`.
