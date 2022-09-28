From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove outdated protobuf versions
Date: Wed, 28 Sep 2022 17:36:20 +0000
Message-ID: <193370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following security advisory affects releases before 3.16.1, 3.17.3 and prior while fixes are only provided for 3.18.x and later.

https://github.com/protocolbuffers/protobuf/security/advisories/GHSA-8gq9-2x98-w8hf

> A parsing vulnerability for the MessageSet type in the ProtocolBuffers versions prior to and including 3.16.1, 3.17.3, 3.18.2, 3.19.4, 3.20.1 and 3.21.5 for protobuf-cpp, and versions prior to and including 3.16.1, 3.17.3, 3.18.2, 3.19.4, 3.20.1 and 4.21.5 for protobuf-python can lead to out of memory failures. A specially crafted message with multiple key-value per elements creates parsing issues, and can lead to a Denial of Service against services receiving unsanitized input. We recommend upgrading to versions 3.18.3, 3.19.5, 3.20.2, 3.21.6 for protobuf-cpp and 3.18.3, 3.19.5, 3.20.2, 4.21.6 for protobuf-python. Versions for 3.16 and 3.17 are no longer updated.

We should therefore consider versions before 3.18.x end of life.

cc @jonringer

This affects:
- [x] `protobuf3_17`
  - [x] `ghidra` @roblabla 
  - [x] `python2Packages.protobuf` @knedlsepp 
- [x] `protobuf3_11`
  - Removed in #193365 
- [x] `protobuf3_8`
  - [x] `ibus-engines.mozc`
    - #193416 
  - [x] `fcitx-engines.mozc` @ericsagnes  @gebner 
  - [x] `python3.pkgs.tensorboardx` @lebastr @akamaus
    - #193416 
  - [x] `rippled` @offlinehacker @RaghavSood 
    - #193416 
- [x] `protobuf3_7`
  - [x] `hadoop` @illustris 
    - https://github.com/NixOS/nixpkgs/pull/193665
  - [x] `mysql57`@LeSuisse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193370
