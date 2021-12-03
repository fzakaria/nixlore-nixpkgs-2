From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] nixos/top-level.nix: Declare dependencies
Date: Fri, 03 Dec 2021 16:06:47 +0000
Message-ID: <148456.patch.413be2c77e68@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/413be2c77e68fde0476a9154387b2f14e18a2ba2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 79ba60c3e805..38e6e79f4264 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -61,6 +61,10 @@ in
     (mkRemovedOptionModule [ "nesting" "clone" ] "Use `specialisation.«name» = { inheritParentConfig = true; configuration = { ... }; }` instead.")
     (mkRemovedOptionModule [ "nesting" "children" ] "Use `specialisation.«name».configuration = { ... }` instead.")
     ../build.nix
+    ../../misc/assertions.nix
+    ../../misc/version.nix
+    ../../misc/label.nix
+    ../../config/system-path-core.nix
   ];
 
   options = {
