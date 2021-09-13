From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ungoogled-chromium 92.0.4515.159 crashes with wayland flags
Date: Mon, 13 Sep 2021 20:51:19 +0000
Message-ID: <137688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137688
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
~
❯ chromium --enable-features=UseOzonePlatform --ozone-platform=wayland
[281477:281477:0913/134642.439438:ERROR:cursor_loader.cc(115)] Failed to load a platform cursor of type kNull

(chromium:281477): Gtk-WARNING **: 13:46:42.481: Theme file for capitaine-cursors-white has no directories
[281513:281513:0913/134642.514926:ERROR:gpu_init.cc(441)] Passthrough is not supported, GL is egl
[281513:281513:0913/134642.519897:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[281477:281477:0913/134642.591404:ERROR:platform_shared_memory_region_posix.cc(47)] Descriptor access mode (0) differs from expected (2)
zsh: trace trap (core dumped)  chromium --enable-features=UseOzonePlatform --ozone-platform=wayland

~
❯ which chromium
/etc/profiles/per-user/cole/bin/chromium

~
❯ readlink -f $(which chromium)
/nix/store/ilhrxff0xz1dfh3jlr8hr7yvngyj4l0w-ungoogled-chromium-92.0.4515.159/bin/chromium
```

cc: @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137688
