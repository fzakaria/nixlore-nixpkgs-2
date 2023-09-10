From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:03:54 +0000
Message-ID: <254359.patch.634f49b91824@nixpkgs.nixlore.dev>
In-Reply-To: <254359@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359/commits/634f49b91824ef2ca35a0d0fafca676597670201
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/howdy/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ho/howdy/package.nix

diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
new file mode 100644
index 000000000000..336a613b5403
--- /dev/null
+++ b/pkgs/by-name/ho/howdy/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchurl
+, dpkg
+, python3
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "howdy";
+  version = "2.6.1";
+
+  src = fetchurl {
+    url = "https://github.com/boltgolt/howdy/releases/download/v${finalAttrs.version}/howdy_${finalAttrs.version}.deb";
+    hash = "sha256-wQQynYx/VFCLMXrH+5eC6uQQQYe6xlfuioCu7rQGyE8=";
+  };
+
+  nativeBuildInputs = [ dpkg ];
+
+  buildInputs = [ python3 ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    mv -t $out lib usr/share
+
+    patchShebangs $out/lib/security/howdy/cli.py
+    ln -s $out/lib/security/howdy/cli.py $out/bin/howdy
+  '';
+
+  meta = with lib; {
+    description = "Windows Hello™ style facial authentication for Linux";
+    homepage = "https://github.com/boltgolt/howdy";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kashw2 ];
+    platforms = platforms.linux;
+  };
+})
