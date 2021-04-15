From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Adjust NetBSD example systems
Date: Thu, 15 Apr 2021 04:46:44 +0000
Message-ID: <119511.patch.a2650e125701@nixpkgs.nixlore.dev>
In-Reply-To: <119511@nixpkgs.nixlore.dev>
References: <119511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119511/commits/a2650e125701ab20730bb79ab28072c749919a51
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecate the odd one so no breaking change.
---
 lib/systems/examples.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 838b648e5822..654d6f69af01 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -248,9 +248,18 @@ rec {
 
   # BSDs
 
-  amd64-netbsd = {
+  # Deprecate
+  amd64-netbsd = x86_64-netbsd;
+
+  x86_64-netbsd = {
+    config = "x86_64-unknown-netbsd";
+    libc = "nblibc";
+  };
+
+  x86_64-netbsd-llvm = {
     config = "x86_64-unknown-netbsd";
     libc = "nblibc";
+    useLLVM = true;
   };
 
   #
