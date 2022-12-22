From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox fails to load cursors on Wayland
Date: Thu, 22 Dec 2022 22:55:36 +0000
Message-ID: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Firefox fails to load cursors on v108. The following message is recieved for all cursor types:

```
Gdk-Message: 17:51:21.641: Unable to load left_ptr from the cursor theme
```

It seems to be because Firefox has stopped profile icons (either `~/.icons` or `~/.local/share/icons`). Some people on [reddit](https://old.reddit.com/r/swaywm/comments/zasy6c/cursor_theme_stopped_working_in_firefox_with_a/) fixed it by symlinking to `/usr/share/icons` but I tried that it didn't work so I am guessing there needs to be a nix specific workaround to fix this. I am running dwl (not sway) but it seems to be a wayland issue.

### Steps To Reproduce

Run firefox v108 on wayland with `MOZ_ENABLE_WAYLAND=1`.

### Expected behavior

Cursors are loaded.

### Additional context

The issues fixes if you run it on XWayland `GDK_BACKEND=x11 MOZ_ENABLE_WAYLAND=0`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207339
