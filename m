From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doas: fix recursive calls to doas
Date: Thu, 12 Aug 2021 12:32:18 +0000
Message-ID: <133622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133622
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Copy of main commit msg
Previously, for processes launched by `doas` the unwrapped `doas` binary preceded the setuid-wrapped `doas` binary in `PATH`.

This caused error `doas: not installed setuid` when running `doas` from processes launched by `doas`.

`doas` seems to short-circuit the `PATH` lookup when called like `doas -u myuser doas -u myuser ...` so the error doesn't appear in this case.

###### Things done
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133622
base-commit: 5d73f669a84b5271ae0993244b389411794a1a47
