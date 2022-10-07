From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.nscd: drop _gateway lookups
Date: Fri, 07 Oct 2022 10:58:25 +0000
Message-ID: <194916.patch.dea764781475@nixpkgs.nixlore.dev>
In-Reply-To: <194916@nixpkgs.nixlore.dev>
References: <194916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194916/commits/dea764781475e72a97bf2bb31e8d791b275e4d49
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has shown to be flaky in the VM test, at least when running on
the aarch64 ofborg builder(s).

I assume it's some flakyness in systemd-networkd not being fully up, or
at least not up to the point that it properly replies to the _gateway
request.

This part of the test is supposed to test external (non-glibc) nss
module lookup for the host database works, which is already sufficiently
covered in the previous checks (for *.localhost). Drop these redundant
checks. We're not integration-testing networkd here.
---
 nixos/tests/nscd.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/nixos/tests/nscd.nix b/nixos/tests/nscd.nix
index e3daf31f6dc1..7bb6d90c3d4e 100644
--- a/nixos/tests/nscd.nix
+++ b/nixos/tests/nscd.nix
@@ -84,21 +84,6 @@ in
               assert "::1" in output
               assert "127.0.0.1" not in output
 
-              # ahosts
-              output = machine.succeed("getent ahosts _gateway")
-
-              # returns something like the following:
-              # 10.0.2.2        STREAM _gateway
-              # 10.0.2.2        DGRAM
-              # 10.0.2.2        RAW
-              # fe80::2         STREAM
-              # fe80::2         DGRAM
-              # fe80::2         RAW
-
-              # Verify we see both ip addresses
-              assert "10.0.2.2" in output
-              assert "fe80::2" in output
-
       start_all()
       machine.wait_for_unit("default.target")
 
