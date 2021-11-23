From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xxh: init at 0.8.7
Date: Tue, 23 Nov 2021 21:32:54 +0000
Message-ID: <147189.patch.424f07f328f2@nixpkgs.nixlore.dev>
In-Reply-To: <147189@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189/commits/424f07f328f2b696aa316da6b0302eae4152b46d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xxh/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix    |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/networking/xxh/default.nix

diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
new file mode 100644
index 000000000000..99a0cc17e06d
--- /dev/null
+++ b/pkgs/tools/networking/xxh/default.nix
@@ -0,0 +1,20 @@
+{ lib, fetchFromGitHub, buildPythonApplication, pexpect, pyyaml, openssh }:
+buildPythonApplication rec{
+  pname = "xxh";
+  version = "0.8.7";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    hash = "sha256-AKfiFBaV8DC/Z7Bc+ZpwcJor/mzYomUaQKKobKXICn4=";
+  };
+  propagatedBuildInputs = [ pexpect pyyaml openssh ];
+  meta = with lib; {
+    description = "Bring your favorite shell wherever you go through the ssh";
+    homepage = "https://github.com/xxh/xxh";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.pasqui23 ];
+    platforms = platforms.all;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76b708f76c84..aee551573508 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10165,6 +10165,8 @@ in {
     inherit (pkgs.xorg) xorgserver;
   };
 
+  xxh = callPackage ../tools/networking/xxh { };
+
   xxhash = callPackage ../development/python-modules/xxhash { };
 
   yahooweather = callPackage ../development/python-modules/yahooweather { };
