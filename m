From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `virtualisation.useNixStoreImage = true` pulls pulseaudio into derivation closure
Date: Wed, 11 Oct 2023 16:10:26 +0000
Message-ID: <260475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Make an arbitrary change to pulseaudio
2. Build a NixOS test that does not use audio (note that `sound.enable` is `false` by default, so most tests don't use it)
4. Observe that `qemu-utils` is rebuilt when `virtualisation.useNixStoreImage` is set to `true`.

### Additional context

This is about the derivation closure size, i.e. the number of build dependencies and the potential for unnecessary rebuilds.

I believe this might be solvable by using a `qemu-utils` that is derived from the correct `qemu` package for the test, or by calling `qemu` directly.

### Notify maintainers



### Metadata

Discovered using nixpkgs 27fcd46fa18df36d270174246e7bd8f1787129ff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260475
