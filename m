From: "Ethan Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlint: init at 0.15.1
Date: Mon, 21 Jun 2021 03:50:39 +0000
Message-ID: <127625.patch.1c2b098fa4d9@nixpkgs.nixlore.dev>
In-Reply-To: <127625@nixpkgs.nixlore.dev>
References: <127625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127625/commits/1c2b098fa4d9631aef34f9d61fbbbb4a31eb52dc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gitlint/default.nix | 44 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/gitlint/default.nix

diff --git a/pkgs/tools/misc/gitlint/default.nix b/pkgs/tools/misc/gitlint/default.nix
new file mode 100644
index 000000000000..014cc76e7138
--- /dev/null
+++ b/pkgs/tools/misc/gitlint/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, gitMinimal
+, arrow
+, click
+, sh
+, wheel
+}:
+
+buildPythonApplication rec {
+  pname = "gitlint";
+  version = "0.15.1";
+
+  src = fetchFromGitHub {
+    owner = "jorisroovers";
+    repo = "gitlint";
+    rev = "v${version}";
+    sha256 = "sha256-CqmE4V+svSuQAsoX0I3NpUqPU5CQf3fyCHJPrjUjHF4=";
+  };
+
+  nativeBuildInputs = [ wheel ];
+
+  propagatedBuildInputs = [
+    arrow
+    click
+    sh
+  ];
+
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  checkInputs = [
+    gitMinimal
+  ];
+
+  meta = {
+    description = "Linting for your git commit messages";
+    homepage = "http://jorisroovers.github.io/gitlint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1213a05d66c1..44ff91a8f938 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1535,6 +1535,8 @@ in
 
   gitless = callPackage ../applications/version-management/gitless { python = python3; };
 
+  gitlint = python3Packages.callPackage ../tools/misc/gitlint { };
+
   gitter = callPackage  ../applications/networking/instant-messengers/gitter { };
 
   gjs = callPackage ../development/libraries/gjs { };
