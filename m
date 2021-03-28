From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpegthumbs requires ffmpeg 4 past v20.11.80
Date: Sun, 28 Mar 2021 02:33:35 +0000
Message-ID: <117857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117857
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Dolphin does not generate video thumbnails on unstable after the update to v20.12.1 [here](https://github.com/NixOS/nixpkgs/commit/76dca5fa45215f65d2fc197f36623e037ba2434b#diff-34eaa49f3c386aec3d21326432cfec3cdc6c471f8c94d8c2b8834c52a668c0c7). Removing `av_register_all()` in [this](https://github.com/KDE/ffmpegthumbs/commit/18c39bcc353221b19a998c5be4e0090d823dd646) change appears to have resulted in dropping compatibility with ffmpeg 3. Updating the `ffmpegthumbs.nix` to reference `ffmpeg_4` instead of `ffmpeg_3` fixes the issue.

**To Reproduce**
Steps to reproduce the behavior:
1. Reference dolphin, ffmpegthumbs
2. Enable video thumbnails in dolphin

**Expected behavior**
See thumbnail generated for video files

**Notify maintainers**
@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117857
