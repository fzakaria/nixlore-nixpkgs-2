From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: the-powder-toy segfaults on aarch64-darwin
Date: Mon, 24 Jan 2022 22:14:34 +0000
Message-ID: <156625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156625
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the-powder-toy segfaults when trying to execute it on aarch64-darwin.

```ShellSession
$ ./result/bin/powder
[1]    90495 killed     ./result/bin/powder
$ echo $?            
137
```

### Steps To Reproduce
```ShellSession
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix run --impure nixpkgs#the-powder-toy
```

### Expected behavior
It should run and launch the game.

### Notify maintainers
@abbradar @siraben @NixOS/darwin-maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixpkgs-22.05pre348320.cc68710784f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156625
