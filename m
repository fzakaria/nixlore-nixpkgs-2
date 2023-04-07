From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkFlutterApp without FOD
Date: Fri, 07 Apr 2023 11:03:29 +0000
Message-ID: <225145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225145
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many upstream projects don't commit a pubspec.lock.

This is very bad, because pub treats ^1.2.0 as <= 1.2.0 <= 1.3 (so the newer minor versions are allowed)

Therefore, this kills reproducibility.

The first step to solve this would be to make infrastructure, probably based on https://github.com/flafydev/dart-flutter-nix that uses fetchers to build the pub cache, instead of resolving deps with Pub in a FOD

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225145
