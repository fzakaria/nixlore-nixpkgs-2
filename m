From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidof: init at unstable-2005-01-25
Date: Sun, 10 Sep 2023 15:30:46 +0000
Message-ID: <254432.patch.b4b7b90c0c68@nixpkgs.nixlore.dev>
In-Reply-To: <254432@nixpkgs.nixlore.dev>
References: <254432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254432/commits/b4b7b90c0c689dd5b22dd97678326fe6a41a84eb
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pidof/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pi/pidof/package.nix

diff --git a/pkgs/by-name/pi/pidof/package.nix b/pkgs/by-name/pi/pidof/package.nix
new file mode 100644
index 000000000000..a56d0c59bd4f
--- /dev/null
+++ b/pkgs/by-name/pi/pidof/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation {
+  pname = "pidof";
+  version = "unstable-2005-01-25";
+  src = fetchzip {
+    url = "http://www.nightproductions.net/downloads/pidof_source.tar.gz";
+    hash = "sha256-DsZrmBMUgnAkiteMgsYrPEJu78RueK4J8q0UX4aBNEs=";
+  };
+
+  makeFlags = [ "CC=cc" ];
+
+  # Makefile tries to change the owner :/
+  installPhase = ''
+    runHook preInstall
+    install pidof -Dt $out/bin/
+    install pidof.1 -Dt $out/share/man/man1/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A utility to display the PID number for a given process name";
+    platforms = with platforms; darwin;
+    # Manpage says "This is free software", so I guess that's what it is?
+    license = with licenses; [ free ];
+    maintainers = with maintainers; [ atemu ];
+  };
+}
