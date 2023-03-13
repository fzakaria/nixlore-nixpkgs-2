From: "Austin Platt" <austin.platt@artificial.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mermerd: init at 0.6.1
Date: Mon, 13 Mar 2023 09:55:46 +0000
Message-ID: <220969.patch.0f695a44a5f9@nixpkgs.nixlore.dev>
In-Reply-To: <220969@nixpkgs.nixlore.dev>
References: <220969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220969/commits/0f695a44a5f9512f82192f12a875a3213dbb7030
X-GitHub-Login: austin-artificial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/mermerd/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/database/mermerd/default.nix

diff --git a/pkgs/development/tools/database/mermerd/default.nix b/pkgs/development/tools/database/mermerd/default.nix
new file mode 100644
index 000000000000..53291e2e0a03
--- /dev/null
+++ b/pkgs/development/tools/database/mermerd/default.nix
@@ -0,0 +1,30 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "mermerd";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "KarnerTh";
+    repo = "mermerd";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8GXI5UEDGx5E+YzcAoguvKeNTwpC5ftReIvrKGg31ZA=";
+  };
+
+  vendorHash = "sha256-RSCpkQymvUvY2bOkjhsyKnDa3vezUjC33Nwv0+O4OOQ=";
+
+  # the tests expect a database to be running
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Create Mermaid-Js ERD diagrams from existing tables";
+    homepage = "https://github.com/KarnerTh/mermerd";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ austin-artificial ];
+    changelog = "https://github.com/KarnerTh/mermerd/releases/tag/v${version}";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3922e04e8527..5a2ce8810708 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18439,6 +18439,8 @@ with pkgs;
 
   meraki-cli = python3Packages.callPackage ../tools/admin/meraki-cli { };
 
+  mermerd = callPackage ../development/tools/database/mermerd { };
+
   python-matter-server = with python3Packages; toPythonApplication python-matter-server;
 
   minify = callPackage ../development/web/minify { };
