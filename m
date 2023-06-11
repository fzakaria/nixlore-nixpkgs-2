From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: apply patch to fix gallium-xa detection
Date: Sun, 11 Jun 2023 23:22:35 +0000
Message-ID: <237265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237265
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit applies a patch submitted upstream that allows mesa's meson to set `gallium-xa` automatically depending on (a large number of) other features' enablement/disablement.

  https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/23581

In order to get mesa to do this detection for us, we must use `mesonAutoFeatures="auto"` for mesa; otherwise it cannot distinguish between `auto` and `enabled`.

Without this commit, mesa does not make it past the configurePhase on powerpc64le.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux
  - [ ] aarch64-linux (in progress)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237265
base-commit: 67fb9fa50f2eeca8e11022726a07fc43718d0443
