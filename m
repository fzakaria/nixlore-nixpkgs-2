From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.trivial: Add meta
Date: Tue, 18 May 2021 23:05:27 +0000
Message-ID: <123597.patch.14f54a8b3c61@nixpkgs.nixlore.dev>
In-Reply-To: <123597@nixpkgs.nixlore.dev>
References: <123597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123597/commits/14f54a8b3c61282fcecf116db8ace6e1ea63ebe4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/test.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/trivial-builders/test.nix b/pkgs/build-support/trivial-builders/test.nix
index cdc16b8af34d..204fb54fca3d 100644
--- a/pkgs/build-support/trivial-builders/test.nix
+++ b/pkgs/build-support/trivial-builders/test.nix
@@ -43,4 +43,11 @@ nixosTest {
       ${./test.sh} 2>/dev/console
     """)
   '';
+  meta = {
+    license = lib.licenses.mit; # nixpkgs license
+    maintainers = with lib.maintainers; [
+      roberth
+    ];
+    description = "Run the Nixpkgs trivial builders tests";
+  };
 }
