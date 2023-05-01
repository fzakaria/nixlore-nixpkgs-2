From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logo-ls: init at 1.3.7
Date: Mon, 01 May 2023 05:34:28 +0000
Message-ID: <229230.patch.4fe2ddf284c8@nixpkgs.nixlore.dev>
In-Reply-To: <229230@nixpkgs.nixlore.dev>
References: <229230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229230/commits/4fe2ddf284c83daa5fe2d245e8cdbf083e157da2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/logo-ls/default.nix | 36 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/misc/logo-ls/default.nix

diff --git a/pkgs/tools/misc/logo-ls/default.nix b/pkgs/tools/misc/logo-ls/default.nix
new file mode 100644
index 000000000000..7fd09afad22c
--- /dev/null
+++ b/pkgs/tools/misc/logo-ls/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "logo-ls";
+  version = "1.3.7";
+
+  src = fetchFromGitHub {
+    owner = "Yash-Handa";
+    repo = "logo-ls";
+    rev = "v${version}";
+    hash = "sha256-jxUowWhvtFJ5EyYVzmNmgNQ2/MOR1VU3TY10t2j615c=";
+  };
+
+  vendorHash = "sha256-p0rM8dZwwwARh2crtOkq1HtJKnxsvLKg1Bhm/5mtESM=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installManPage logo-ls.1.gz
+  '';
+
+  meta = with lib; {
+    description = "Modern ls command with vscode like File Icon and Git Integrations";
+    homepage = "https://github.com/Yash-Handa/logo-ls";
+    changelog = "https://github.com/Yash-Handa/logo-ls/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe499cceff89..23d93c2bea41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9166,6 +9166,8 @@ with pkgs;
 
   lockfileProgs = callPackage ../tools/misc/lockfile-progs { };
 
+  logo-ls = callPackage ../tools/misc/logo-ls { };
+
   logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
     # https://www.elastic.co/support/matrix#logstash-and-jvm
     jre = jdk11_headless;
