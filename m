From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Sat, 05 Nov 2022 09:12:58 +0000
Message-ID: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proof of concept stemming from https://github.com/NixOS/rfcs/pull/131

Problem statement:
- single attribute name for `fetch*` hashes would be nice; the currently most common are `sha256` and `hash`
- copy&paste of hash from upstream seems attractive (e.g. https-secured release announcements)
- SRI hashes (`hash` attribute on nixpkgs level) only support base64 encoding
- upstreams don't use base64 encoding commonly
- implementing on nixpkgs level allows *immediate* usage; with nix we'd have to wait at least a year, I think

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199660
base-commit: cae3751e9f74eea29c573d6c2f14523f41c2821a
