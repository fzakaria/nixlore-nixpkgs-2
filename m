From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nar-serve: fix failure
Date: Tue, 28 Jun 2022 21:47:56 +0000
Message-ID: <179492.patch.6ca37da1f52a@nixpkgs.nixlore.dev>
In-Reply-To: <179492@nixpkgs.nixlore.dev>
References: <179492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179492/commits/6ca37da1f52ad6b07d7a54fd97f5d04ef97bcb58
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python library `os` was used without being imported causing the
test to fail. Furthermore a path that returned a 404 was queried with
curl.
---
 nixos/tests/nar-serve.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nar-serve.nix b/nixos/tests/nar-serve.nix
index bb95ccb36911..a2a17977e988 100644
--- a/nixos/tests/nar-serve.nix
+++ b/nixos/tests/nar-serve.nix
@@ -27,6 +27,7 @@ import ./make-test-python.nix (
         };
       };
     testScript = ''
+      import os
       start_all()
 
       # Create a fake cache with Nginx service the static files
@@ -41,7 +42,7 @@ import ./make-test-python.nix (
       drvHash = drvName.split("-")[0]
       server.wait_for_unit("nar-serve.service")
       server.succeed(
-          "curl -o hello -f http://localhost:8383/nix/store/{}/bin/hello".format(drvHash)
+          "curl -o hello -f http://localhost:8383/{}/bin/hello".format(drvHash)
       )
     '';
   }
