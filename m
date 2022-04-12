From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix 2.7.0 issue with nix-commands for multiple output path derivations.
Date: Tue, 12 Apr 2022 02:28:06 +0000
Message-ID: <168354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168354
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This one's a real oddball.
I first noticed it on a fresh Debian VM. I reproduced the issue on my NixOS box, and 2 separate Debian 11 VMs that were created explicitly for this purpose.

So with a fresh box, adding only `curl`, `sh <( https://nixos.org/install; ) --daemon;` ( currently v2.7.0 ) and then adding `experimental-features = nix-command flakes` to `~/.config/nix/nix.conf`, certain packages which have multiple output paths will fail to install with `nix profile install nixpkgs#jq`, but work fine with `nix-env -i jq`.

Verifying and repairing the full store had no effect. Forcing `--no-registries` had no effect. Forcing refresh and everything else I could think of - no luck.

I did the full trace, tried wiping out Nix and starting over. When it kept popping up I spun VMs to make certain. A partial trace for the failure is below, but suffice to say that's it's lengthy and not really interesting to dig through.

What is interesting though is that this works:

`nix profile install nixpkgs#jq.{bin,doc,man,dev,lib,out}`

`nix shell` will add binaries to `PATH` but still prints the same errors, and I imagine if you actually needed `lib` or something as a runtime dependency you'd be in trouble.

More interesting still is that at any given member of the output chain, it always almost gripes that the previous member is unavailable or within ~2 members. This tells me "references between output paths are not properly caught by the generic builder".

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ sh <( curl -L https://nixos.org/install; ) --daemon;
...

$ cat <<EOF > ~/.config/nix/nix.conf
system = x86_64-linux
experimental-features = nix-command flakes
build-users-group = nixbld
EOF

$ nix profile install nixpkgs\#legacyPackages.x86_64-linux.jq    \
              --refresh --impure --verbose --show-trace --debug  \
              --sync-before-registering;
...
instantiated 'hook' -> '/nix/store/80mc0ycwsg25ll205jr403w96c6vq731-hook.drv'
instantiated 'CVE-2019-13232-1.patch' -> '/nix/store/2jaq3wj2schdhdhr9f099wbfngs68m75-CVE-2019-13232-1.patch.drv'
instantiated 'CVE-2019-13232-2.patch' -> '/nix/store/r0m0zn5s8jk11nlwg0lsasvsp25p4iza-CVE-2019-13232-2.patch.drv'
instantiated 'CVE-2019-13232-3.patch' -> '/nix/store/icqkc30jw51bwgdyfk14wpy5i2pm2ap0-CVE-2019-13232-3.patch.drv'
instantiated 'unzip60.tar.gz' -> '/nix/store/mxycw8zj6d5rarx1fhxkkb1lacyd9gch-unzip60.tar.gz.drv'
instantiated 'unzip-6.0' -> '/nix/store/749svxn13d6bsg6p4chbs5av6p206rcl-unzip-6.0.drv'
instantiated 'source' -> '/nix/store/wzc8pwx06x4f567bscx2g1652in05s2x-source.drv'
instantiated 'onig-6.9.7.1' -> '/nix/store/h24s8rf1i2ibq2ch790yfm7fjas9qxdv-onig-6.9.7.1.drv'
instantiated 'hook' -> '/nix/store/8sv7g5b2r684hzx324zb8cv63s0gyg5s-hook.drv'
instantiated 'hook' -> '/nix/store/wdpi0jzxa59qclw916c1dvda9qz9bygi-hook.drv'
instantiated 'patchutils-0.3.3.tar.xz' -> '/nix/store/p513asp5216fpa1wsr18qf0wr7vg2w74-patchutils-0.3.3.tar.xz.drv'
instantiated 'patchutils-0.3.3' -> '/nix/store/y1mnhbn2pyx5jn782wv84p97xpx5d62c-patchutils-0.3.3.drv'
instantiated 'fix-tests-when-building-without-regex-supports.patch' -> '/nix/store/dadkz8vawvm8dmiy5aj1vlg8rqs8f3k8-fix-tests-when-building-without-regex-supports.patch.drv'
instantiated 'source' -> '/nix/store/0img5x7lnkxk306ny7ivypjx957lwsgb-source.drv'
instantiated 'jq-1.6' -> '/nix/store/p2rd53ylw9ydffrf23r2lk1riqdy2vy3-jq-1.6.drv'
evaluating uncached attribute legacyPackages.x86_64-linux.jq
evaluating uncached attribute legacyPackages.x86_64-linux.jq.outputName
error: opening directory '/nix/store/li593k0xg3drb4bsh3l0avjq0nz0gq05-jq-1.6': No such file or directory
download thread shutting down
```
### Expected behavior
`jq` outputs should install all outputs "to the left of" the named `outPath` in this case `out`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I tried a million of the old tricks to `repair/ixup` the store, restart the daemon, etc, etc. Honestly I think the most likely situation is that something has changed in the latest `nix-v2.4.7` primops, causing misbehavior in this edge case.

`jq` was not the only effected package, but I only encountered issues with packages who define multiple output paths.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m";                                                                                                                  
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-13-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168354
