From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce target host ssh roundtrip by moving `systemd-run` logic out of `nixos-rebuild`
Date: Wed, 04 Oct 2023 10:53:28 +0000
Message-ID: <258974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

              When using `--target-host`, this is an extra ssh roundtrip that could be avoided if we make `switch-to-configuration` responsible for re-execing itself in `systemd-run` - ie move all the new logic into that command (or a custom wrapper for it).

_Originally posted by @roberth in https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1345481867_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258974
