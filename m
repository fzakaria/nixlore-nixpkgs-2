From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unused: init at 0.2.0
Date: Fri, 18 Dec 2020 10:14:41 +0000
Message-ID: <107143.patch.edfb9f443919@nixpkgs.nixlore.dev>
In-Reply-To: <107143@nixpkgs.nixlore.dev>
References: <107143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107143/commits/edfb9f4439192c962e78f484b62f88b95e703e13
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/unused/default.nix | 28 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/unused/default.nix

diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
new file mode 100644
index 000000000000..2714a5d75bf6
--- /dev/null
+++ b/pkgs/development/tools/unused/default.nix
@@ -0,0 +1,28 @@
+{ rustPlatform, fetchFromGitHub, lib, stdenv
+, pkgconfig
+, cmake
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "unused";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "unused-code";
+    repo = "unused";
+    rev = version;
+    sha256 = "0ympdwqv9l66cn1cmg7g2d1rsq34a2bp5yv22ljr859hbk3w1jbq";
+  };
+
+  nativeBuildInputs = [ pkgconfig cmake ];
+
+  cargoSha256 = "1scs4yjf70k54i94d520xkd1q4wbqfcs5048j7zhiphmkykx22br";
+
+  meta = with lib; {
+    homepage = "https://github.com/unused-code/unused/";
+    license = licenses.mit;
+    description = "A tool to identify potentially unused code";
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25adca6946e4..1b315bd5b6f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12221,6 +12221,8 @@ in
 
   universal-ctags = callPackage ../development/tools/misc/universal-ctags { };
 
+  unused = callPackage ../development/tools/unused { };
+
   vagrant = callPackage ../development/tools/vagrant {};
 
   vala-language-server = callPackage ../development/tools/vala-language-server {};
