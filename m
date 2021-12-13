From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64 build blocking release-channel for x86 users
Date: Mon, 13 Dec 2021 13:17:11 +0000
Message-ID: <150532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150532
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As can be seen on https://status.nixos.org/ the channel `release-21.11` has been blocked by build failures for quite a few days now.
The culprit is (most of the time) firefox for aarch64.
While it is reasonable to have single release-channel that keeps aarch64 and x86 in sync, this channel currently also serves as the x86-only channel and thus x86 users are affected by failing aarch64 builds.
This is especially unfortunate with some important security updates pending (*cough* log4j).
Given that we have `nixos-21.11-aarch64` we should probably also add `nixos-21.11-x86` and update documentation to advise for usage of the platform specific channel unless one has an heterogeneous system landscape and requires both channels to be in sync (as delivered by `nixos-21.11`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150532
