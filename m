From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uxplay: init at 2021-04-27
Date: Tue, 27 Apr 2021 18:59:48 +0000
Message-ID: <120918.patch.8c3e9afc8402@nixpkgs.nixlore.dev>
In-Reply-To: <120918@nixpkgs.nixlore.dev>
References: <120918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120918/commits/8c3e9afc840272ec4ba8a91669f4cfb88962eae9
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uxplay/default.nix | 47 +++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/servers/uxplay/default.nix

diff --git a/pkgs/servers/uxplay/default.nix b/pkgs/servers/uxplay/default.nix
new file mode 100644
index 000000000000..f249ecc698dc
--- /dev/null
+++ b/pkgs/servers/uxplay/default.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, pkg-config, fetchFromGitHub, cmake, openssl, gstreamer, gst-plugins-base, gst-plugins-good, gst-plugins-bad, gst-plugins-ugly, avahi, avahi-compat, libplist }:
+
+stdenv.mkDerivation rec {
+  pname = "uxplay";
+  version = "2021-04-27";
+
+  src = fetchFromGitHub {
+    owner = "antimof";
+    repo = "UxPlay";
+    rev = "6a473d6026480c47b6d9f1b2d619039da3cd36ba";
+    sha256 = "1qvknydshqivdnljckciiav0lws896nzwyhn852fqwvp1v2h59pb";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    openssl
+    libplist
+    pkg-config
+  ];
+
+  buildInputs = [
+    avahi
+    avahi-compat
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv uxplay $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "An open-source AirPlay mirroring service";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ mschneider ];
+    platforms = platforms.unix;
+  };
+}
