From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mediawiki: harded non-default name for apache group
Date: Wed, 07 Jun 2023 12:41:05 +0000
Message-ID: <236446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236446
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since 23.05 (likely since https://github.com/NixOS/nixpkgs/pull/227990), `mediawiki` sets `/var/lib/mediawiki/uploads` to be owned by `mediawiki`/`apache`, but apache’s group is `wwwdata` by default.


### Steps To Reproduce

Steps to reproduce the behavior:
1. Activate mediawiki
2. Notice that `/var/lib/mediawiki/uploads` has the wrong group, also in `/etc/tmpfiles.d/00-nixos.conf`

### Expected behavior

I’d expect `/var/lib/mediawiki/uploads` to be owned by a group that the httpd process is in.

### Additional context

I assume that using `cfg.httpd.group` instead of `"apache"` here might help:

https://github.com/nixOS/nixpkgs/commit/d309952a5ddc3a97b7d126463281f63c3bb74505#diff-d5ebcb76b79f99356a6bcdf00640a1be79d4976df4c99a33ee8802d6bee133f6L11

### Notify maintainers

@Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@richard:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.05 (Stoat), 23.05.20230529.0f7f5ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236446
