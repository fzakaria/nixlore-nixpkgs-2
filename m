From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25
Date: Fri, 07 Oct 2022 18:22:30 +0000
Message-ID: <194957.patch.d676d20878f2@nixpkgs.nixlore.dev>
In-Reply-To: <194957@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957/commits/d676d20878f20a529816d262df61470d6257dd13
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vs/vsmartcard-pcsc-relay/package.nix      | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix

diff --git a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
new file mode 100644
index 000000000000..a277b2c63fa8
--- /dev/null
+++ b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libtool,
+  autoreconfHook,
+  pcsclite,
+  libnfc,
+  python3,
+  help2man,
+  gengetopt,
+  vsmartcard-vpcd,
+  darwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vsmartcard-pcsc-relay";
+
+  inherit (vsmartcard-vpcd) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/pcsc-relay";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    libtool
+    pkg-config
+    help2man
+  ];
+
+  buildInputs =
+    [
+      pcsclite
+      libnfc
+      gengetopt
+      (python3.withPackages (
+        pp: with pp; [
+          pyscard
+          pycrypto
+          pbkdf2
+          pillow
+          gnureadline
+        ]
+      ))
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.PCSC
+    ];
+
+  meta = {
+    description = "Relays a smart card using an contact-less interface";
+    homepage = "https://frankmorgner.github.io/vsmartcard/pcsc-relay/README.html";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    broken = stdenv.isDarwin;
+    maintainers = with lib.maintainers; [ stargate01 ];
+  };
+})
