From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: fix qemu_test being used in normal VMs
Date: Wed, 21 Oct 2020 11:09:33 +0000
Message-ID: <101246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101246
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It looks like since PR #49403 the VMs built by `nixos-rebuild built-vm` are using the stripped-down qemu package, which lacks gtk and spice support.

###### Things done

- [x] Tested that `nixosTests` uses `qemu_test` package
- [x] Tested that `build-vm` uses the normal `qemu` package
- [x] Test I have not broken more things by removing `config.system.build.qemu`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101246
base-commit: 46fac2ff10730138f329109368810ada52988ff1
