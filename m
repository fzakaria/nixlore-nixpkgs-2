From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildah: newgidmap not found - missing dependency on uidmap?
Date: Fri, 16 Jun 2023 09:36:37 +0000
Message-ID: <238070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238070
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using Ubuntu 22.04.2 LTS with home-manager, configured with nixpkgs 23.05.

When I run `nix shell nixpkgs#buildah` and then run `buildah`, I get the following error.

```
Error during setresgid(0): Invalid argument                                                               
ERRO[0000] finding newgidmap: exec: "newgidmap": executable file not found in $PATH                       
ERRO[0000] (Unable to determine exit status)         
```

It's possible to workaround this by installing the `uidmap` in Ubuntu using `sudo apt-get install uidmap`.

### Steps To Reproduce

As above.

### Expected behavior

I wouldn't expect to have to install the `uidmap` package on my base Ubuntu operating system, I'd expect it to be supported via the distribution.

### Notify maintainers

@Profpatsch

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/szznid54xdgn4idxym2dsg166swah5dc-nix-info
copying path '/nix/store/szznid54xdgn4idxym2dsg166swah5dc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-43-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - channels(adrian-hesketh): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238070
