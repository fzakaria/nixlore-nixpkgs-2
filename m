From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/tests/lvm2: add comment recommending a test
Date: Fri, 14 Jan 2022 04:27:00 +0000
Message-ID: <154981.patch.4b3ebfb126c3@nixpkgs.nixlore.dev>
In-Reply-To: <154981@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981/commits/4b3ebfb126c3652dda4a1ca9d43647d88fe6ae1d
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lvm2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/lvm2/default.nix b/nixos/tests/lvm2/default.nix
index 285e14390410..2ba17809569a 100644
--- a/nixos/tests/lvm2/default.nix
+++ b/nixos/tests/lvm2/default.nix
@@ -5,6 +5,7 @@
 , kernelVersionsToTest ? [ "4.19" "5.4" "5.10" "5.15" "latest" ]
 }:
 
+# For quickly running a test, the nixosTests.lvm2.lvm-thinpool-linux-latest attribute is recommended
 let
   tests = let callTest = p: lib.flip (import p) { inherit system pkgs; }; in {
     thinpool = { test = callTest ./thinpool.nix; kernelFilter = lib.id; };
