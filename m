From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: surf: Functionality reliant on WebKitWebExtension broken
Date: Fri, 04 Mar 2022 07:53:47 +0000
Message-ID: <162727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Functionality that relies on [surf’s WebKitWebExtension](https://git.suckless.org/surf/file/webext-surf.c.html) (vertical/horizontal scrolling for the 2.1 release) does not work with the (unpatched) version in Nixpkgs.

### Steps to reproduce

1. Launch surf (built without patches).
2. Browse to a page that requires scrolling to observe all content.
3. Observe that ctrl+j, ctrl+k, etc. does not scroll the page.

### Additional context

Confirmed to be working for surf 2.1 (the current version we have in Nixpkgs) on non-NixOS distribution using their own package manager. Will attempt to have a look at this if I can find the cycles, but I am not intimately familiar with WebKit.

### Notify maintainers

@joachifm

### Metadata

```console
> nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.96, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.336282.ed02c2ba038, nixos-unstable-22.05pre358459.3e072546ea9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162727
