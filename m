From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-json-cli: init at 8.2.3
Date: Fri, 28 Jul 2023 14:28:24 +0000
Message-ID: <245883.patch.8bc62e5eee21@nixpkgs.nixlore.dev>
In-Reply-To: <245883@nixpkgs.nixlore.dev>
References: <245883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245883/commits/8bc62e5eee21226398cc0cc2e26125ceca5ce2a6
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../office/task-json-cli/default.nix          | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/office/task-json-cli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79564e8a178f..7ab20bdbf979 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3897,6 +3897,11 @@
     githubId = 14032;
     name = "Daniel Brockman";
   };
+  DCsunset = {
+    github = "DCsunset";
+    githubId = 23468812;
+    name = "DCsunset";
+  };
   ddelabru = {
     email = "ddelabru@redhat.com";
     github = "ddelabru";
diff --git a/pkgs/applications/office/task-json-cli/default.nix b/pkgs/applications/office/task-json-cli/default.nix
new file mode 100644
index 000000000000..8961738a78ea
--- /dev/null
+++ b/pkgs/applications/office/task-json-cli/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildNpmPackage rec {
+  pname = "task-json-cli";
+  version = "8.2.3";
+
+  src = fetchFromGitHub {
+    owner = "task-json";
+    repo = "task.json-cli";
+    rev = "v${version}";
+    hash = "sha256-+USjDt/BIG4sD/q2M5yAWY3uSyul4t/e/8qjOoqwEoE=";
+  };
+
+  npmDepsHash = "sha256-zFGzPqN3dVJQq0LutGfcDCX9qrGrJxWPrDQVPXtuR7w=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --zsh completion/_tj
+  '';
+
+  meta = with lib; {
+    description = "Command-line todo management app based on task.json format";
+    homepage = "https://github.com/task-json/task.json-cli";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ DCsunset ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8ae9ba72535..3befe069f017 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35492,6 +35492,8 @@ with pkgs;
 
   todiff = callPackage ../applications/misc/todiff { };
 
+  task-json-cli = callPackage ../applications/office/task-json-cli { };
+
   todo-txt-cli = callPackage ../applications/office/todo.txt-cli { };
 
   todofi-sh = callPackage ../applications/office/todofi.sh { };
