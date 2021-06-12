From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv crashes when started in fullscreen with vulkan
Date: Sat, 12 Jun 2021 01:26:18 +0000
Message-ID: <126638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126638
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
when starting mpv in fullscreen mode using the vulkan api it crashes immediately.
starting mpv with the vulkan api in windowed mode and then going fullscreen is fine though. 

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p mpv`
2. `mpv video.mkv --fs --gpu-api=vulkan`

**Expected behavior**
Using the `--fs/--fullscreen` flag should be fine

**Additional context**
crash log:
```
[vo/gpu/vulkan/libplacebo] vk->CreateSwapchainKHR(vk->dev, &sinfo, PL_VK_ALLOC, &p->swapchain): VK_ERROR_INITIALIZATION_FAILED (../src/vulkan/swapchain.c:540)
[vo/gpu/vulkan/libplacebo] Failed (re)creating swapchain!
Error opening/initializing the VO window.
Exiting... (Fatal error)
```

**Notify maintainers**
@AndersonTorres @fpletz @globin @ma27 @tadeokondrak

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.05.906.cedcf2565c6 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.906.cedcf2565c6, nixos-hardware, nixos-unstable-21.11pre294109.fbfb79400a0"`
 - channels(kaine): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute:
  - mpv
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126638
