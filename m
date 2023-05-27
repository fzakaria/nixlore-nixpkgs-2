From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Sat, 27 May 2023 17:13:37 +0000
Message-ID: <160802.c1565600030@nixpkgs.nixlore.dev>
In-Reply-To: <160802@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#issuecomment-1565600030
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I rebased the PR and it's now ready for review again. The default config is unchanged (dynamically-linked QEMU) so it's unlikely to introduce new breakages. To use statically-linked QEMU, set `boot.binfmt.preferStaticEmulators = true;`.

For the default case with dynamically-linked QEMU, we unfortunately still need the wrapper despite preserve-argv0 support having been upstreamed to strip out the `LD_*` environment variables so they don't cause spurious prints like

```
ERROR: ld.so: object 'some-foreign.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
```

## How To Test

1. Run `nix-build -A nixosTests.systemd-binfmt`
	- The `chroot` test is added which makes use of the new `qemu-user-static`
2. Activate a config with this PR applied
3. Confirm that `nix-build --system aarch64-linux -A hello --check` works
4. Activate a config with `boot.binfmt.preferStaticEmulators = true;`
5. Open `/etc/nix/nix.conf` and observe that `extra-sandbox-paths` is now empty
	- Yay purity!
6. Confirm that `nix-build --system aarch64-linux -A hello --check` still works
	- Sadly `nix-build --system aarch64-linux -A coreutils --check` doesn't work now
7. Try chrooting into [ArchLinuxARM-aarch64-latest.tar.gz](http://os.archlinuxarm.org/os/ArchLinuxARM-aarch64-latest.tar.gz)
