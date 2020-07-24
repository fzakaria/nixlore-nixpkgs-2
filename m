From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] matrix-corporal: init at 1.9.0
Date: Fri, 24 Jul 2020 16:25:48 +0000
Message-ID: <93777.patch.d673858bb32e@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/d673858bb32ef0e24eb1d1e235d143d00f9faf8d
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++++++
 maintainers/team-list.nix                |  1 +
 pkgs/servers/matrix-corporal/default.nix | 22 ++++++++++++++++++++++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/servers/matrix-corporal/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0acf720c4ebc..791f674c8bd7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1855,6 +1855,12 @@
     githubId = 245394;
     name = "Hannu Hartikainen";
   };
+  dandellion = {
+    email = "daniel@dodsorf.as";
+    github = "dali99";
+    githubId = 990767;
+    name = "Daniel Olsen";
+  };
   danderson = {
     email = "dave@natulte.net";
     github = "danderson";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d07f602f0da1..b6a28680b76b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -77,6 +77,7 @@ with lib.maintainers; {
       mguentner
       ekleog
       ralith
+      dandellion
     ];
     scope = "Maintain the ecosystem around Matrix, a decentralized messenger.";
   };
diff --git a/pkgs/servers/matrix-corporal/default.nix b/pkgs/servers/matrix-corporal/default.nix
new file mode 100644
index 000000000000..a58494c4d20c
--- /dev/null
+++ b/pkgs/servers/matrix-corporal/default.nix
@@ -0,0 +1,22 @@
+{lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule {
+  pname = "matrix-corporal";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "devture";
+    repo = "matrix-corporal";
+    rev = "1.9.0";
+    sha256 = "0zwfvlhp9j3skz6ryi01d7ps3wm8kb3njcbjf0bl1gv2h0cjhlji";
+  };
+
+  vendorSha256 = "1fghbl0b418ld5szjafbiz3vp773skc0l6kaif5c2vsh2ivgr6hl";
+
+  meta = with lib; {
+    homepage = "https://github.com/devture/matrix-corporal";
+    description = "Reconciliator and gateway for a managed Matrix server";
+    maintainers = [ teams.matrix.members ];
+    license = licenses.agpl3;
+  };
+}
