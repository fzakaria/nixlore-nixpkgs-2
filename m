From: "Derek Kulinski" <d@kulinski.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use a single substituteInPlace
Date: Mon, 09 May 2022 04:05:07 +0000
Message-ID: <172129.patch.34667101f808@nixpkgs.nixlore.dev>
In-Reply-To: <172129@nixpkgs.nixlore.dev>
References: <172129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172129/commits/34667101f8088d118e3840a8f9ccc5b8a6c1f7f9
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/salt/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 3c8f4333dc20..adf6654a77f3 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -56,13 +56,12 @@ python3.pkgs.buildPythonApplication rec {
     # https://github.com/saltstack/salt/commit/070597e525bb7d56ffadede1aede325dfb1b73a4
     # https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=259279
     # https://github.com/saltstack/salt/pull/61163
-    substituteInPlace requirements/zeromq.txt \
-      --replace 'pyzmq>=17.0.0,<22.0.0 ; python_version < "3.9"' 'pyzmq>=17.0.0 ; python_version < "3.9"'
-    substituteInPlace requirements/zeromq.txt \
+    substituteInPlace "requirements/zeromq.txt" \
+      --replace 'pyzmq>=17.0.0,<22.0.0 ; python_version < "3.9"' 'pyzmq>=17.0.0 ; python_version < "3.9"' \
       --replace 'pyzmq>19.0.2,<22.0.0 ; python_version >= "3.9"' 'pyzmq>19.0.2 ; python_version >= "3.9"'
   '';
 
-  # Don't fix dependencies on Darwin
+  # Don't use fixed dependencies on Darwin
   USE_STATIC_REQUIREMENTS = "0";
 
   # The tests fail due to socket path length limits at the very least;
