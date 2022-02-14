From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/using/configuration: Add "Configure with Flakes"
Date: Mon, 14 Feb 2022 22:27:19 +0000
Message-ID: <160061.patch.257fcc32c943@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061/commits/257fcc32c9437d30a56a98288878379b2d8e0420
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/configuration.chapter.md | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 760875d9e1fd..33f053694867 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -38,6 +38,43 @@ A user's nixpkgs configuration is stored in a user-specific configuration file l
 }
 ```
 
+## Configure with Flakes {#sec-configure-with-flakes}
+
+Users of the experimental Flakes feature, can set arguments using the `parameters` input. This is an input to the `nixpkgs` flake, which must provide the attribute `lib.pkgsParameters`.
+
+First, create a subflake; a flake in a subdirectory.
+
+```nix
+# ./nixpkgs-parameters/flake.nix
+{
+  description = "Parameters for Nixpkgs";
+  outputs = { self }: {
+    lib.pkgsParameters = {
+      overlays = [ ];
+      buildSystem = null; # same as host system
+      config = {
+        allowBroken = true;
+      };
+    };
+  };
+}
+```
+
+Then, inject it into nixpkgs with `follows`.
+
+```nix
+# ./flake.nix (section)
+{
+  inputs.nixpkgs.inputs.parameters.follows = "parameters";
+  inputs.parameters.url = "./nixpkgs-parameters";
+
+  outputs = { nixpkgs, ... }:
+    {
+      # ...
+    };
+}
+```
+
 ## Installing broken packages {#sec-allow-broken}
 
 There are two ways to try compiling a package which has been marked as broken.
