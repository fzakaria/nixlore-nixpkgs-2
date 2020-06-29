From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Mon, 29 Jun 2020 01:40:32 +0000
Message-ID: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This has been out for a bit and the FireFox release due tomorrow requires 3.53+
As noted in #89438, there are some issues with this update. They were most likely introduced in https://github.com/nss-dev/nss/commit/eee8f82abbffbbd07691e5581c4c990d0a1bd317.

Looking at how we're building this, I noticed that we're using the legacy build system.
The new one depends on gyp, which depends on python2. That's not great, but at least it works.

~The patches are commented out, because with them it fails~

cc @andir @vcunat

###### TODO
- [x] test if anything besides compiling works
- [x] fix patches
- [x] test cross compiling
- [ ] test darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91746
base-commit: 821dba740e7240d9df3a56072700cdc6b0f2471f
