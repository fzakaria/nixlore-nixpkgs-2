From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outguess: init at 0.2.2
Date: Tue, 27 Oct 2020 06:33:05 +0000
Message-ID: <101824.patch.9ff10e03e34c@nixpkgs.nixlore.dev>
In-Reply-To: <101824@nixpkgs.nixlore.dev>
References: <101824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101824/commits/9ff10e03e34cf540414ecbcf33811b0a5c5ffab8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/outguess/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/tools/security/outguess/default.nix

diff --git a/pkgs/tools/security/outguess/default.nix b/pkgs/tools/security/outguess/default.nix
new file mode 100644
index 000000000000..04ca25389988
--- /dev/null
+++ b/pkgs/tools/security/outguess/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "outguess";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "resurrecting-open-source-projects";
+    repo = "outguess";
+    rev = version;
+    sha256 = "1wz0cpwg0r8sz46klhd78pmcbncmi2ih4r4ydb60l5vpjr1xf07j";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Universal steganographic tool";
+    homepage = "https://github.com/resurrecting-open-source-projects/outguess";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ siraben ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f1cb87dcc5c..5a4b2bd8fc4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6101,6 +6101,8 @@ in
 
   otpw = callPackage ../os-specific/linux/otpw { };
 
+  outguess = callPackage ../tools/security/outguess { };
+
   overcommit = callPackage ../development/tools/overcommit { };
 
   overmind = callPackage ../applications/misc/overmind { };
