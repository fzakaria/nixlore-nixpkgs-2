From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tbox: init at 1.7.3
Date: Sun, 22 Jan 2023 12:02:41 +0000
Message-ID: <212093.patch.d0d0bd0270d6@nixpkgs.nixlore.dev>
In-Reply-To: <212093@nixpkgs.nixlore.dev>
References: <212093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212093/commits/d0d0bd0270d6f4b3d9a8c91957407e012300cb78
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tbox/default.nix | 44 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/tbox/default.nix

diff --git a/pkgs/development/libraries/tbox/default.nix b/pkgs/development/libraries/tbox/default.nix
new file mode 100644
index 000000000000..5339acb8f54c
--- /dev/null
+++ b/pkgs/development/libraries/tbox/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gitUpdater
+, enableXml ? true
+, enableZip ? true
+, enableHash ? true
+, enableRegex ? true
+, enableObject ? true
+, enableCharset ? true
+, enableDatabase ? true
+, enableCoroutine ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tbox";
+  version = "1.7.3";
+
+  src = fetchFromGitHub {
+    owner = "tboox";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-6SqMvwxKSiJO7Z33xx7cJoECu5AJ1gWF8ZsiERWx8DU=";
+  };
+
+  configureFlags = [ "--demo=no" ] ++ lib.optional enableXml "--xml=yes"
+    ++ lib.optional enableZip "--zip=yes"
+    ++ lib.optional enableHash "--hash=yes"
+    ++ lib.optional enableRegex "--regex=yes"
+    ++ lib.optional enableObject "--object=yes"
+    ++ lib.optional enableCharset "--charset=yes"
+    ++ lib.optional enableDatabase "--database=yes"
+    ++ lib.optional enableCoroutine "--coroutine=yes";
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "A glib-like cross-platform C library";
+    homepage = "https://docs.tboox.org";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ candyc1oud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 649e19e17661..c61065dfcf05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32851,6 +32851,8 @@ with pkgs;
 
   taskopen = callPackage ../applications/misc/taskopen { };
 
+  tbox = callPackage ../development/libraries/tbox { };
+
   tdesktop = qt6Packages.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
     abseil-cpp = abseil-cpp_202206;
   };
