From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Node v18+ (and soon v16) has changed to using quictls instead of openssl, nixpkgs derivation is outdated
Date: Thu, 10 Nov 2022 10:53:38 +0000
Message-ID: <200515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200515
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Official nodejs has changed to using quictls (OpenSSL fork with QUIC support). This can be proven by looking at `process.versions` of downloaded nodejs binaries from https://nodejs.org/dist/v18.12.1/node-v18.12.1-linux-x64.tar.xz.

However the current nixpkgs derivation for nodejs still uses `openssl` and not `quictls`.

Nixpkgs does have `quictls` already available https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/quictls/default.nix.

This change is necessary for when NodeJS will have proper quic support.

Older NodeJS versions will still need to use the original openssl.

See the change log here: https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V18.md.

And also https://github.com/nodejs/node/pull/45286 which landed in https://github.com/nodejs/node/compare/4124b037743abb8f80a9d4b78a3b3f6aa64a18f9...9fb612e61cd541076152fe847e0e820fc90d76db.

This change is also occurring for v16 too: https://github.com/nodejs/node/pull/45274

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200515
