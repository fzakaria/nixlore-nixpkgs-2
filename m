From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rootless podman/slirp4netns sandbox blocks dns
Date: Thu, 11 May 2023 00:15:00 +0000
Message-ID: <231191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231191
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Slirp4netns does not resolve hostnames because the chain of `/etc/resolv.conf` passes through `/nix/store`.

On my NixOS system my `/etc/resolv.con` is a symlink to `/etc/static/resolv.conf`. The path to `/etc/static` is in the Nix store though, `/nix/store/...-etc/etc`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `podman` package
2. As non-root run a container and do a query, for example: `podman run --rm -it busybox busybox nslookup nixos.org 10.0.2.3`
3. See `no servers could be reached`
4. Link `/etc/resolv.conf` directly: `sudo ln -rsf /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf`
5. Run container again, and see that query works.

### Additional context

In the process list it can be seen that podman started `slirp4netns` with the argument `--enable-sandbox`. The docs and sandbox code make it clear DNS will not work if `/etc/resolv.conf` is outside of `/etc` and `/run`. There's even a warning message that should tell you about it. The warning doesn't work in this case because it uses `realpath()` which skips over the intermediate links.

### Notify maintainers

@adisbladis
@saschagrunert
@vdemeester
@zowoq

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 23.05 (Stoat), 23.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(kenny): `""`
 - nixpkgs: `/nix/store/zjpd6dn9kza8zl3l17cwgyifsxbvi3nb-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231191
