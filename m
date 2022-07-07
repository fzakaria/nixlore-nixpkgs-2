From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] goda: init at 0.5.1
Date: Thu, 07 Jul 2022 05:22:28 +0000
Message-ID: <180424.patch.4622c4e10331@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/4622c4e103312c25d50d7864a9766d1475de7d6d
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/goda/default.nix | 27 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/goda/default.nix

diff --git a/pkgs/development/tools/goda/default.nix b/pkgs/development/tools/goda/default.nix
new file mode 100644
index 000000000000..43f78aa70693
--- /dev/null
+++ b/pkgs/development/tools/goda/default.nix
@@ -0,0 +1,27 @@
+{ lib, nix-update-script, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "goda";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "loov";
+    repo = "goda";
+    rev = "v${version}";
+    sha256 = "sha256-tXXUDeqGjv6T2eI/VJ+kwPKJLT7D1nO9BaKN5FHS34I=";
+  };
+
+  vendorSha256 = "sha256-OyQEw6mRrRneo3T8wns0doU4lxJYEoilTd30xctLBJ4=";
+
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/loov/goda";
+    description = "Go Dependency Analysis toolkit";
+    maintainers = with maintainers; [ michaeladler ];
+    license = licenses.mit;
+    mainProgram = "goda";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bd1a2186dbb..aeb012220a58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -426,6 +426,8 @@ with pkgs;
 
   glade = callPackage ../development/tools/glade { };
 
+  goda = callPackage ../development/tools/goda { };
+
   gojq = callPackage ../development/tools/gojq { };
 
   gpick = callPackage ../tools/misc/gpick { };
