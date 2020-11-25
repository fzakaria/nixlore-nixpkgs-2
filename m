From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 15:34:04 +0000
Message-ID: <104885.c733779303@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-733779303
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close this then as there's a high chance that this is an upstream "bug". Additionally Ozone and VA-API are both experimental.

AFAIK [ozone/linux: add --enable-features=UseOzonePlatform](https://bugs.chromium.org/p/chromium/issues/detail?id=1085700) caused a few regressions (e.g. [1119303](https://bugs.chromium.org/p/chromium/issues/detail?id=1119303)) and the video playback issue could be one of them (or it is e.g. due to incompatible system dependencies, Wayland compositor, etc.). In either case this will likely resolve itself in the future (M88+) and I'm keeping an eye on that stuff anyway.

**Updates / notes to self:**
- Google Chrome 87.0.4280.66 can play videos without XWayland (and no error messages during playback) but falls back to software rendering (SwiftShader) so this might be why (but Chrome's Wayland support is worse)
- Chromium 87.0.4280.66 returns exactly one (error) message when I try to play a video (compositor: Sway):
  ```
  [14919:14:1125/165116.241893:ERROR:client_native_pixmap_dmabuf.cc(252)] Failed to mmap dmabuf: Function not implemented (38)
  ```
  - Cannot test software rendering as `--disable-gpu` crashes the browser at startup
  - Video playback under Weston doesn't work either (but dmabuf related errors/issues are more likely driver related anyway)
- The `Failed to mmap dmabuf: Permission denied (13)` might only occur with Mesa 20.1: [Native GPU memory buffers unusable with mesa 20.1.1](https://bugs.chromium.org/p/chromium/issues/detail?id=1095578)
  - My test setup uses Mesa 20.2.3 (r600 driver)
