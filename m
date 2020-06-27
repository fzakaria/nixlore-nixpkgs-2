From: "Bailey Stoner" <monokrome@monokro.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add iim
Date: Sat, 27 Jun 2020 04:27:38 +0000
Message-ID: <91657.patch.ce29b660f820@nixpkgs.nixlore.dev>
In-Reply-To: <91657@nixpkgs.nixlore.dev>
References: <91657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91657/commits/ce29b660f8204f88c21042184462a82d1f6e7c17
X-GitHub-Login: monokrome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/iim/default.nix            | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/applications/networking/irc/iim/default.nix

diff --git a/pkgs/applications/networking/irc/iim/default.nix b/pkgs/applications/networking/irc/iim/default.nix
new file mode 100644
index 000000000000..05043b41dc08
--- /dev/null
+++ b/pkgs/applications/networking/irc/iim/default.nix
@@ -0,0 +1,23 @@
+with import <nixpkgs> {}; stdenv.mkDerivation {
+  name = "iim";
+
+  src = fetchgit {
+    url = "https://github.com/c00kiemon5ter/iim";
+    rev = "220958e4e00156cbf67bf3cb4d60af25094f5428";
+    sha256 = "1db51bf6kj3718k3z4mwrh8p90ns1f2yxcyrj8ykkg0x61qzh5mz";
+  };
+
+  buildPhase = "make iim CFLAGS='-D_GNU_SOURCE -std=c99 -Os -Wall -Wextra -pedantic'";
+
+  installPhase = ''
+    mkdir -p $out/bin;
+    cp iim $out/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/c00kiemon5ter/iim";
+    license = stdenv.lib.licenses.mit;
+    description = "iim is as a complete rewrite of the original ii from suckless.org";
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
