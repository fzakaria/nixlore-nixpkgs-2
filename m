From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Have IOSurface depend on Libsystem rather than XPC
Date: Sun, 06 Mar 2022 19:22:30 +0000
Message-ID: <163052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163052
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The IOSurface framework as defined by the apple-source-releases depends on XPC. This causes redefinition errors because other frameworks get these definitions from Libsystem. There was an attempt to fix it in PR #161561, but this causes [build problems due to Libsystem and libc++ being incompatible currently](https://github.com/NixOS/nixpkgs/pull/161561#issuecomment-1056063573), so it was reverted in PR #162681.

### Steps To Reproduce
The first problem:
1. Build something that depends on Libsystem and IOSurface, like `mac-notification-sys`.

The second problem:
1. Apply the patch having IOSurface depend on Libsystem rather than XPC.
2. Build something depending on IOSurface and libc++, like `xcbuild`.

### Expected behavior
The incompatibility between Libsystem and libc++ should be fixed so we can have IOSurface properly depend on Libsystem without causing problems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163052
