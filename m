From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2.pkgs.wcwidth: add missing python2 dependency
Date: Thu, 03 Aug 2023 14:47:09 +0000
Message-ID: <246976.patch.809de4d2107c@nixpkgs.nixlore.dev>
In-Reply-To: <246976@nixpkgs.nixlore.dev>
References: <246976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246976/commits/809de4d2107ce19971a8f577dbbb5436b3adcacc
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/wcwidth/default.nix | 10 ++++++++++
 pkgs/top-level/python2-packages.nix                  |  4 ++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/python2-modules/wcwidth/default.nix

diff --git a/pkgs/development/python2-modules/wcwidth/default.nix b/pkgs/development/python2-modules/wcwidth/default.nix
new file mode 100644
index 000000000000..8424fa462503
--- /dev/null
+++ b/pkgs/development/python2-modules/wcwidth/default.nix
@@ -0,0 +1,10 @@
+{ backports-functools-lru-cache
+, wcwidth
+}:
+
+wcwidth.overridePythonAttrs(oldAttrs: {
+  propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
+    backports-functools-lru-cache
+  ];
+})
+
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index c791f4359f63..7b36e82f99fb 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -83,6 +83,10 @@ with self; with super; {
     doCheck = false;  # circular dependency with pytest
   });
 
+  wcwidth = callPackage ../development/python2-modules/wcwidth {
+    inherit wcwidth;
+  };
+
   wheel = callPackage ../development/python2-modules/wheel { };
 
   zeek = disabled super.zeek;
