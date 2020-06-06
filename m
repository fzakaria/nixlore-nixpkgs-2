From: "koral" <mail@cmoreau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-cli: init at 0.9.0
Date: Sat, 06 Jun 2020 15:01:01 +0000
Message-ID: <89661.patch.6ba082db9082@nixpkgs.nixlore.dev>
In-Reply-To: <89661@nixpkgs.nixlore.dev>
References: <89661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89661/commits/6ba082db9082fc6de9169e928142dff1e0981dbf
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/github/cli/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/github/cli/default.nix

diff --git a/pkgs/development/tools/github/cli/default.nix b/pkgs/development/tools/github/cli/default.nix
new file mode 100644
index 000000000000..878ba79affd7
--- /dev/null
+++ b/pkgs/development/tools/github/cli/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "cli";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "cli";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "050wqjng0l42ilaiglwm1mzrrmnk0bg9icnzq9sm88axgl4xpmdy";
+  };
+
+  vendorSha256 = "0s99bjmsafnzhl3s2lcybxgsw1s4i1h3vh6p40gz4vsfhndidqrq";
+
+  subPackages = [ "cmd/gh" ];
+
+  meta = with lib; {
+    description = "GitHub’s official command line tool";
+    homepage = "https://cli.github.com";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.koral ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbac14b4852e..49361dfd0734 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19490,6 +19490,8 @@ in
 
   ghostwriter = libsForQt5.callPackage ../applications/editors/ghostwriter { };
 
+  github-cli = callPackage ../development/tools/github/cli { };
+
   gitweb = callPackage ../applications/version-management/git-and-tools/gitweb { };
 
   gksu = callPackage ../applications/misc/gksu { };
