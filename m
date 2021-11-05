From: "hissssst" <hissssst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbound forward-zone and other names quoting
Date: Fri, 05 Nov 2021 16:43:49 +0000
Message-ID: <144763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144763
X-GitHub-Login: hissssst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Current behaviour

```
services.unbound.settings.forward-zone = [
  {
    name = "hello.";
    forward-addr = [ "1.2.3.4" ];
  }
];
```

Generates
```
forward-zone:
  name: hello.
  forward-addr: 1.2.3.4
```

### Desired behaviour

```
services.unbound.settings.forward-zone = [
  {
    name = "hello.";
    forward-addr = [ "1.2.3.4" ];
  }
];
```

Generates
```
forward-zone:
  name: "hello."
  forward-addr: 1.2.3.4
```

These quotes around `hello.` are important and without them unbound fails to work correctly

### Notify maintainers
@ehmry @fpletz @globin

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.15, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(flynn): `"nixos-21.11pre303315.16105403bdd"`
 - channels(root): `"nixos-21.11pre303315.16105403bdd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144763
