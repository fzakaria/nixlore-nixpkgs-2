From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legdur: init at 0.3.0
Date: Tue, 07 Feb 2023 18:17:35 +0000
Message-ID: <215172.patch.243c4214f279@nixpkgs.nixlore.dev>
In-Reply-To: <215172@nixpkgs.nixlore.dev>
References: <215172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215172/commits/243c4214f27954fdb515fbc2c2dd87fd705481c8
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/legdur/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/legdur/default.nix

diff --git a/pkgs/tools/misc/legdur/default.nix b/pkgs/tools/misc/legdur/default.nix
new file mode 100644
index 000000000000..0f4228168dca
--- /dev/null
+++ b/pkgs/tools/misc/legdur/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchCrate
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "legdur";
+  version = "0.3.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-IKwEL5TKDDMX5AunRZI04MNAuv/w1pD39in8+j41P4Q=";
+  };
+
+  cargoHash = "sha256-JLiAwgghgaoINEo10My2Tc6vG9iaNL1mOe4fG/udcGw=";
+
+  meta = with lib; {
+    description = "keep your legacy durable, detect changes to your directories over time";
+    longDescription = ''
+      A simple CLI program to compute hashes of large
+      sets of files in large directory structures and
+      compare them with a previous snapshot
+    '';
+    homepage = "https://hg.sr.ht/~cyplo/legdur";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ _0x4A6F ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65452c7ac96b..9f4021e66447 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1967,6 +1967,8 @@ with pkgs;
 
   lefthook = callPackage ../applications/version-management/lefthook { };
 
+  legdur = callPackage ../tools/misc/legdur { };
+
   legit = callPackage ../applications/version-management/legit { };
 
   lucky-commit = callPackage ../applications/version-management/lucky-commit {
