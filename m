From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitpert: init at 0.0.7
Date: Mon, 17 Aug 2020 03:44:45 +0000
Message-ID: <95641.patch.218ac27037ae@nixpkgs.nixlore.dev>
In-Reply-To: <95641@nixpkgs.nixlore.dev>
References: <95641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95641/commits/218ac27037ae71ac1717cfbec3796c29de07dc54
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/gitpert/default.nix         | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-and-tools/gitpert/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/gitpert/default.nix b/pkgs/applications/version-management/git-and-tools/gitpert/default.nix
new file mode 100644
index 000000000000..84f3cdd335aa
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/gitpert/default.nix
@@ -0,0 +1,22 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "gitpert";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "augmentable-dev";
+    repo = "gitpert";
+    rev = "v${version}";
+    sha256 = "11fs74j8ibq9zqmp87j91l7m34iwgh9bwlf7rb68liq6x9d4kj28";
+  };
+
+  vendorSha256 = "1n7j3wjbls8xlavv0p9116g4bj0phdicywnk4z2s8zl180m3zqhn";
+
+  meta = with lib; {
+    description = "Identify the most relevant git contributors based on commit recency, frequency and impact";
+    homepage = "https://github.com/augmentable-dev/gitpert";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kalbasit ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 878615936ce5..5fbb34e0e179 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3806,6 +3806,8 @@ in
 
   git-big-picture = callPackage ../applications/version-management/git-and-tools/git-big-picture { };
 
+  gitpert = callPackage ../applications/version-management/git-and-tools/gitpert { };
+
   git-crecord = callPackage ../applications/version-management/git-crecord { };
 
   git-lfs = lowPrio (callPackage ../applications/version-management/git-lfs { });
