From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fable: init at 4.1.4
Date: Tue, 30 May 2023 17:55:36 +0000
Message-ID: <235041.patch.c31dfa2513e8@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041/commits/c31dfa2513e8f658d48896f5ad492085b4f9331f
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fable/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/tools/fable/default.nix

diff --git a/pkgs/development/tools/fable/default.nix b/pkgs/development/tools/fable/default.nix
new file mode 100644
index 000000000000..4a2ec5126080
--- /dev/null
+++ b/pkgs/development/tools/fable/default.nix
@@ -0,0 +1,17 @@
+{ buildDotnetGlobalTool, lib }:
+
+buildDotnetGlobalTool {
+  pname = "fable";
+  version = "4.1.4";
+
+  nugetSha256 = "sha256-9wMQj4+xmAprt80slet2wUW93fRyEhOhhNVGYbWGS3Y=";
+
+  meta = with lib; {
+    description = "Fable is an F# to JavaScript compiler";
+    homepage = "https://github.com/fable-compiler/fable";
+    changelog = "https://github.com/fable-compiler/fable/releases/tag/v${version}";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ anpin mdarocha ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7fb73e67ebf..76d878f485cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -810,6 +810,8 @@ with pkgs;
 
   pbm = callPackage ../tools/admin/pbm { };
 
+  fable = callPackage ../development/tools/fable { };
+
   dotnetenv = callPackage ../build-support/dotnet/dotnetenv {
     dotnetfx = dotnetfx40;
   };
