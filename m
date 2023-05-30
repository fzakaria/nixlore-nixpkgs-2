From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pbm: init at 1.3.1
Date: Tue, 30 May 2023 17:55:35 +0000
Message-ID: <235041.patch.00038e264e13@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041/commits/00038e264e13074b7cb769226a830193db981767
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pbm/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/tools/admin/pbm/default.nix

diff --git a/pkgs/tools/admin/pbm/default.nix b/pkgs/tools/admin/pbm/default.nix
new file mode 100644
index 000000000000..7a1997f1d197
--- /dev/null
+++ b/pkgs/tools/admin/pbm/default.nix
@@ -0,0 +1,17 @@
+{ buildDotnetGlobalTool, lib }:
+
+buildDotnetGlobalTool {
+  pname = "pbm";
+  version = "1.3.1";
+
+  nugetSha256 = "sha256-ZG2HFyKYhVNVYd2kRlkbAjZJq88OADe3yjxmLuxXDUo=";
+
+  meta = with lib; {
+    description = "CLI for managing Akka.NET applications and Akka.NET Clusters.";
+    homepage = "https://cmd.petabridge.com/index.html";
+    changelog = "https://cmd.petabridge.com/articles/RELEASE_NOTES.html";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ anpin mdarocha ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5999c3327619..e7fb73e67ebf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -808,6 +808,8 @@ with pkgs;
 
   fsautocomplete = callPackage ../development/tools/fsautocomplete { };
 
+  pbm = callPackage ../tools/admin/pbm { };
+
   dotnetenv = callPackage ../build-support/dotnet/dotnetenv {
     dotnetfx = dotnetfx40;
   };
