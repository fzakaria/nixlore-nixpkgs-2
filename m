From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigpio: init at 79
Date: Tue, 15 Sep 2020 16:51:14 +0000
Message-ID: <98052.patch.bd4b3619d874@nixpkgs.nixlore.dev>
In-Reply-To: <98052@nixpkgs.nixlore.dev>
References: <98052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98052/commits/bd4b3619d874e93a9c4950db63893703a8cde5ed
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pigpio/default.nix | 29 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/pigpio/default.nix

diff --git a/pkgs/applications/misc/pigpio/default.nix b/pkgs/applications/misc/pigpio/default.nix
new file mode 100644
index 000000000000..d78df5b73739
--- /dev/null
+++ b/pkgs/applications/misc/pigpio/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "pigpio";
+  version = "79";
+
+  src = fetchFromGitHub {
+    owner = "joan2937";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0wgcy9jvd659s66khrrp5qlhhy27464d1pildrknpdava19b1r37";
+  };
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace '$(DESTDIR)/opt/pigpio/cgi' '$(DESTDIR)/$(prefix)/cgi' \
+      --replace 'ldconfig' '# ldconfig'
+  '';
+
+  meta = with lib; {
+    description = "Raspberry Pi GPIO module";
+    homepage = "https://github.com/joan2937/pigpio";
+    license = licenses.unlicense;
+    platforms = with platforms; [ arm aarch64 ];
+    maintainers = with maintainers; [ misuzu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0b7d5ea2eca..7cbccabcf3ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25171,6 +25171,8 @@ in
 
   pidgin-opensteamworks = callPackage ../applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks { };
 
+  pigpio = callPackage ../applications/misc/pigpio { };
+
   purple-facebook = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-facebook { };
 
   pikopixel = callPackage ../applications/graphics/pikopixel { };
