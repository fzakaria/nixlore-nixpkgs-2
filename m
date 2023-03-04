From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/libreswan: attempt to fix flakiness
Date: Sat, 04 Mar 2023 22:13:06 +0000
Message-ID: <219580.patch.6a6349cc338d@nixpkgs.nixlore.dev>
In-Reply-To: <219580@nixpkgs.nixlore.dev>
References: <219580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219580/commits/6a6349cc338df56f6d7092382ba22338f1077f03
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/libreswan.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/libreswan.nix b/nixos/tests/libreswan.nix
index ff3d2344a679..aadba941fab1 100644
--- a/nixos/tests/libreswan.nix
+++ b/nixos/tests/libreswan.nix
@@ -107,6 +107,8 @@ in
 
       with subtest("Network is up"):
           alice.wait_until_succeeds("ping -c1 bob")
+          alice.succeed("systemctl restart ipsec")
+          bob.succeed("systemctl restart ipsec")
 
       with subtest("Eve can eavesdrop cleartext traffic"):
           eavesdrop()
