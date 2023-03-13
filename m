From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: "error: opening directory '/nix/store/.../: Too many open files"
Date: Mon, 13 Mar 2023 14:08:23 +0000
Message-ID: <220990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220990
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering this error when trying to `sudo nixos-rebuild -I /path/to/nixpkgs_staging switch`.

I am able to do `sudo nixos-rebuild switch` on latest unstable, but when I try to rebuild from my nixpkgs working tree that is tracking staging, I get this error every time.

I have checked and `LimitNOFILE=1048576` appears in my `/etc/systemd/system/nix-daemon.service.d/overrides.conf` file.

I am on a nixos system.

I asked on matrix, but we weren't able to find an explanation. I'd appreciate any help!

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05pre462304.1e3bac17a6c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `""`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220990
