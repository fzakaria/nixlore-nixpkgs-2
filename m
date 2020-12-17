From: "vldn-dev" <mail@vldn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] purple-gowhatsapp: init at 0.4.1
Date: Thu, 17 Dec 2020 17:42:53 +0000
Message-ID: <107109.patch.da0451c0c1ac@nixpkgs.nixlore.dev>
In-Reply-To: <107109@nixpkgs.nixlore.dev>
References: <107109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107109/commits/da0451c0c1ac913e8ff2ed1c786e921a69e2abc4
X-GitHub-Login: nullscm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../purple-gowhatsapp/default.nix             | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix
new file mode 100644
index 000000000000..7a54c0867441
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, pidgin }:
+
+stdenv.mkDerivation {
+  pname = "purple-gowhatsapp";
+  version = "2020-12-08";
+
+  src = fetchurl {
+    url = "https://buildbot.hehoe.de/purple-gowhatsapp/builds/libgowhatsapp_0.4.1~gitb84fdd7+gowhatsapp~git64cc8cf_amd64_ubuntu18.04.so";
+    name = "purple-gowhatsapp.so";
+    sha256 = "1g8d4wic96jixkizn8lbszl1nvqrdwjjxqnin9cwfw4wwxmz4ki6";
+  };
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/lib/purple-2
+    cp $src $out/lib/purple-2/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/hoehermann/purple-gowhatsapp";
+    description = "A libpurple/Pidgin plugin for WhatsApp Web.";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ vldn-dev ];
+  };
+}
