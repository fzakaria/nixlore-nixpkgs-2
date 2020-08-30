From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Removal of Machine.nested from test-driver broke several tests (chromium, dhparams, initrd-network-ssh, taskserver, virtualbox)
Date: Sun, 30 Aug 2020 22:13:12 +0000
Message-ID: <96699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96699
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Commit 392415c285b76d1e5111c9bb9e46bc35d6bae5db (#96254) removed the `Machine.nested` API that is still in use by several tests, including the channel-blocking [chromium test](https://hydra.nixos.org/build/126261419), causing them to fail with `AttributeError: 'Machine' object has no attribute 'nested'`.

```console
$ git grep '\.nested' nixos/tests
nixos/tests/chromium.nix:        with machine.nested("Creating a new Chromium window"):
nixos/tests/chromium.nix:        with machine.nested("Waiting for new Chromium window to appear"):
nixos/tests/chromium.nix:        with machine.nested(description):
nixos/tests/dhparams.nix:      with machine.nested("switch to generation ${toString gen}"):
nixos/tests/dhparams.nix:        with machine.nested(f"check bit size of {path}"):
nixos/tests/initrd-network-ssh/default.nix:    with client.nested("waiting for SSH server to come up"):
nixos/tests/taskserver.nix:            with client.nested(f"initialize client for user {user}"):
nixos/tests/taskserver.nix:                with client.nested("importing taskwarrior configuration"):
nixos/tests/taskserver.nix:        with server.nested("(re-)add imperative user bar"):
nixos/tests/virtualbox.nix:      with machine.nested("Checking for privilege escalation"):
nixos/tests/virtualbox.nix:    with machine.nested("Checking for privilege escalation"):
```

**To Reproduce**
```sh
nix build -f . nixosTests.chromium
nix build -f . nixosTests.dhparams
nix build -f . nixosTests.initrd-network-ssh
#nix build -f . nixosTests.taskserver  # taskserver has other issues
#nix build -f . nixosTests.virtualbox.simple-cli  # virtualbox seems to have other issues
```

**Notify maintainers**
@Mic92 @tfc @aszlig @WilliButz @emilazy @cdepillabout

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.59, NixOS, 20.09pre239318.c59ea8b8a0e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(anders): `""`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [nixosTests.chromium, nixosTests.dhparams, nixosTests.initrd-network-ssh, nixosTests.taskserver, nixosTests.virtualbox.simple-cli]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96699
