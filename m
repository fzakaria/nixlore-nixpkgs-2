From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install fails with tarball channel
Date: Mon, 05 Jul 2021 15:19:52 +0000
Message-ID: <129331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129331
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the minimal iso (custom build with ssh enabled and ssh keys), the install build fails because it's looking in the wrong nix store:
```
[root@stratokit-nixos-iso:~]# nixos-install --root /mnt --channel nixpkgs=https://releases.nixos.org/nixos/21.05/nixos-21.05.1240.71326cd12dd/nixexprs.tar.xz --no-channel-copy --show-trace
building the configuration in /mnt/etc/nixos/configuration.nix...
error: opening file '/nix/store/gfzhl0r80gnii61fhxqy7vfwzhrymx5g-nixexprs.tar.xz': No such file or directory
```
**Additional context**

This same command used to work just fine in 20.05 with a 20.05 iso and url. Something seems to have changed with how nix-build finds the store to use?

The file that it wants is in `/mnt/nix/store`. Perhaps the channel downloader listens to `--store` but the channel expander doesn't?

**Notify maintainers**

@Mic92 @edolstra

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1240.71326cd12dd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1240.71326cd12dd"`
 - nixpkgs: `/nix/store/4izm1bncfm4ya84cvv6mwzkahxsjpvig-nixexprs.tar.xz`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: config.system.build.isoImage
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129331
