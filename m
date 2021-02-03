From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patroni: disable
Date: Wed, 03 Feb 2021 18:49:10 +0000
Message-ID: <111792.patch.ee4ceac6c027@nixpkgs.nixlore.dev>
In-Reply-To: <111792@nixpkgs.nixlore.dev>
References: <111792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111792/commits/ee4ceac6c0279aed42a5cab3e5a8fc2cc88fa9b1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has been failing for many months now
```
$ hydra-check patroni
Build Status for nixpkgs.patroni.x86_64-linux on unstable
✖ (Timed out) patroni-1.6.5 from 2021-02-02 - https://hydra.nixos.org/build/136240715

Last Builds:
✖ (Timed out) patroni-1.6.5 from 2021-01-30 - https://hydra.nixos.org/build/135912396
✖ (Timed out) patroni-1.6.5 from 2021-01-24 - https://hydra.nixos.org/build/135615903
✖ (Cancelled) patroni-1.6.5 from 2021-01-22 - https://hydra.nixos.org/build/135435184
✖ (Timed out) patroni-1.6.5 from 2021-01-18 - https://hydra.nixos.org/build/135223171
✖ (Timed out) patroni-1.6.5 from 2021-01-15 - https://hydra.nixos.org/build/135086945
✖ (Timed out) patroni-1.6.5 from 2021-01-14 - https://hydra.nixos.org/build/135080123
✖ (Timed out) patroni-1.6.5 from 2021-01-13 - https://hydra.nixos.org/build/135020305
✖ (Timed out) patroni-1.6.5 from 2021-01-11 - https://hydra.nixos.org/build/134727321
✖ (Timed out) patroni-1.6.5 from 2021-01-09 - https://hydra.nixos.org/build/134702211
```
---
 pkgs/servers/sql/patroni/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/patroni/default.nix b/pkgs/servers/sql/patroni/default.nix
index 682dbe45f7d0..2e86bf22c6db 100644
--- a/pkgs/servers/sql/patroni/default.nix
+++ b/pkgs/servers/sql/patroni/default.nix
@@ -53,5 +53,6 @@ pythonPackages.buildPythonApplication rec {
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = teams.deshaw.members;
+    broken = true; # tests time out
   };
 }
