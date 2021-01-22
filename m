From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/agda: check execution of HelloWorld
Date: Fri, 22 Jan 2021 15:38:20 +0000
Message-ID: <110501.patch.67e43b7453ec@nixpkgs.nixlore.dev>
In-Reply-To: <110501@nixpkgs.nixlore.dev>
References: <110501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110501/commits/67e43b7453ec197e5045f64dc630b57a3160038f
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test that the compiled executable actually runs.
---
 nixos/tests/agda.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/agda.nix b/nixos/tests/agda.nix
index bbdeb7395aa7..ccc6a9bbfd1e 100644
--- a/nixos/tests/agda.nix
+++ b/nixos/tests/agda.nix
@@ -36,6 +36,10 @@ in
         "cp ${hello-world} HelloWorld.agda"
     )
     machine.succeed("agda -l standard-library -i . -c HelloWorld.agda")
+    # Check execution
+    assert "Hello World!" in machine.succeed(
+        "./HelloWorld"
+    ), "HelloWorld does not run properly"
   '';
 }
 )
