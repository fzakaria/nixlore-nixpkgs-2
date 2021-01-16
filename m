From: "P. R. d. O" <d.ol.rod@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] btnx: init at 2019-07-11
Date: Sat, 16 Jan 2021 17:53:35 +0000
Message-ID: <109554.patch.992fc95f0cac@nixpkgs.nixlore.dev>
In-Reply-To: <109554@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554/commits/992fc95f0caceb8baf375e211399fdd0aae89fb0
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/btnx/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/btnx/default.nix

diff --git a/pkgs/tools/inputmethods/btnx/default.nix b/pkgs/tools/inputmethods/btnx/default.nix
new file mode 100644
index 000000000000..0a24259b7ef6
--- /dev/null
+++ b/pkgs/tools/inputmethods/btnx/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, libdaemon }:
+
+stdenv.mkDerivation rec {
+  pname = "btnx";
+  version = "2019-07-11";
+
+  src = fetchFromGitHub {
+    owner = "cdobrich";
+    repo = pname;
+    rev = "ef3f5b9aca798213427831a94ed64ed652438470";
+    sha256 = "1a6sl6d403bd049ds1i0hbkc0q6lh34a0hk2i3ms1jcyazca284r";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libdaemon ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cdobrich/btnx";
+    description = "Daemon that sniffs events from the mouse event handler";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ wolfangaukang ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 355df6b465fb..6ca94d6181fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -176,6 +176,8 @@ in
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
+  btnx = callPackage ../tools/inputmethods/btnx { };
+
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
   castxml = callPackage ../development/tools/castxml { };
