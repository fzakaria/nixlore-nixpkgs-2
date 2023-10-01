From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gonic: allow gonic to perform non-local DNS resolution
Date: Sun, 01 Oct 2023 22:15:43 +0000
Message-ID: <258486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258486
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gonic accesses external services (e.g. Listenbrainz or last.FM) for scrobbling, but it was previously not allowed to read `/etc/resolv.conf`.

This had the effect that, unless a local resolver was configured on the system, any connection attempt would fail due to DNS resolution being unavailable.

Tested [in my configuration](https://cl.tvl.fyi/c/depot/+/9502).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258486
base-commit: 4a6e94773dcb728e18d010b0c168a352c80cade4
