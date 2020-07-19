From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch kills bluetooth keyboard
Date: Sun, 19 Jul 2020 07:21:16 +0000
Message-ID: <93461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93461
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a BLE keyboard, and every time I run `nixos-rebuild switch` and the kernel changes (not sure), it kills my connection and I need to reboot.

I'm guessing it's because the kernel modules are part of the activation and `/run/current-system` already contains the new kernel.

The connection drops when systemd does a bunch of service stop/starts. I've not been able to ascertain exactly what kills it.

Anyway, it seems to me that we also need a `/run/current-kernel`, since we can't switch it without rebooting, unlike `/run/current-system`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93461
