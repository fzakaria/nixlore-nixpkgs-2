From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-dqlite: init at 1.7.0
Date: Sat, 08 Aug 2020 07:13:05 +0000
Message-ID: <94924.patch.3d67c746e5d1@nixpkgs.nixlore.dev>
In-Reply-To: <94924@nixpkgs.nixlore.dev>
References: <94924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94924/commits/3d67c746e5d144cc5848be3889bcb5c5c7b8fcd5
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/go-dqlite/default.nix | 40 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/admin/go-dqlite/default.nix

diff --git a/pkgs/tools/admin/go-dqlite/default.nix b/pkgs/tools/admin/go-dqlite/default.nix
new file mode 100644
index 000000000000..47f04216e4c7
--- /dev/null
+++ b/pkgs/tools/admin/go-dqlite/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, sqlite-replication
+, dqlite
+, raft-canonical
+, libco-canonical
+}:
+buildGoModule rec {
+  pname = "go-dqlite";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "canonical";
+    repo = "go-dqlite";
+    rev = "v${version}";
+    sha256 = "17b0by6vxz7dyrbx7wrrrjn4nd2vlcsdzxwrjkgjzqihgbcx5f75";
+  };
+
+  buildInputs = [
+    dqlite.dev
+    libco-canonical.dev
+    raft-canonical.dev
+    sqlite-replication
+  ];
+
+  buildFlags = [ "-tags libsqlite3" ];
+
+  doCheck = false;
+
+  vendorSha256 = "1j3q52w39bi66al62hcd04rwi86n1p96116vqpwcaw14gvkd9ihb";
+
+  meta = with lib; {
+    description = "A pure-Go client for the dqlite wire protocol";
+    homepage = "https://github.com/canonical/go-dqlite";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mt-caret ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52af1b91e4eb..f74f752f9c80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1947,6 +1947,8 @@ in
 
   go-dependency-manager = callPackage ../development/tools/gdm { };
 
+  go-dqlite = callPackage ../tools/admin/go-dqlite { };
+
   go-neb = callPackage ../applications/networking/instant-messengers/go-neb { };
 
   geckodriver = callPackage ../development/tools/geckodriver { };
