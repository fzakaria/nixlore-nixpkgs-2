From: "Leorize" <leorize+oss@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nftables: fix python module's libnftables lookup
Date: Fri, 09 Dec 2022 22:43:39 +0000
Message-ID: <205380.patch.6705cc8d75a4@nixpkgs.nixlore.dev>
In-Reply-To: <205380@nixpkgs.nixlore.dev>
References: <205380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205380/commits/6705cc8d75a410b796d86208eecd4055abe483dd
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/default.nix         |  7 +++++++
 .../linux/nftables/fix-py-libnftables.patch         | 13 +++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/os-specific/linux/nftables/fix-py-libnftables.patch

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 340ad619ecb6..d0f4c4fb2deb 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -29,6 +29,13 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional withXtables iptables
     ++ lib.optional withPython python3;
 
+  patches = [ ./fix-py-libnftables.patch ];
+
+  postPatch = ''
+    substituteInPlace "py/nftables.py" \
+      --subst-var-by "out" "$out"
+  '';
+
   configureFlags = [
     "--with-json"
     "--with-cli=editline"
diff --git a/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch b/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch
new file mode 100644
index 000000000000..f03a1856760b
--- /dev/null
+++ b/pkgs/os-specific/linux/nftables/fix-py-libnftables.patch
@@ -0,0 +1,13 @@
+diff --git a/py/nftables.py b/py/nftables.py
+index 6daeafc2..07e2c048 100644
+--- a/py/nftables.py
++++ b/py/nftables.py
+@@ -64,7 +64,7 @@ class Nftables:
+ 
+     validator = None
+ 
+-    def __init__(self, sofile="libnftables.so.1"):
++    def __init__(self, sofile="@out@/lib/libnftables.so.1"):
+         """Instantiate a new Nftables class object.
+ 
+         Accepts a shared object file to open, by default standard search path
