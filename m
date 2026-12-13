From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scopebuddy: init at 1.5.1
Date: Sun, 13 Dec 2026 16:04:31 +0000
Message-ID: <601909.patch.9dac2a4b7c53@nixpkgs.nixlore.dev>
In-Reply-To: <601909@nixpkgs.nixlore.dev>
References: <601909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601909/commits/9dac2a4b7c53ca850fb04c0f4b2f58a468b9d3a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e64358160e8897b083fcd804a1797c23faa8bbac)
---
 pkgs/by-name/sc/scopebuddy/package.nix | 94 ++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/sc/scopebuddy/package.nix

diff --git a/pkgs/by-name/sc/scopebuddy/package.nix b/pkgs/by-name/sc/scopebuddy/package.nix
new file mode 100644
index 000000000000..3acc3e0547e2
--- /dev/null
+++ b/pkgs/by-name/sc/scopebuddy/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  bashNonInteractive,
+  coreutils,
+  fetchFromGitHub,
+  gamescope,
+  gawk,
+  gnugrep,
+  gnome-randr,
+  gnused,
+  jq,
+  makeWrapper,
+  nix-update-script,
+  perl,
+  procps,
+  stdenvNoCC,
+  wlr-randr,
+  withGamescope ? true,
+  withGnomeRandr ? true,
+  withWlrRandr ? true,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "scopebuddy";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "OpenGamingCollective";
+    repo = "ScopeBuddy";
+    tag = finalAttrs.version;
+    hash = "sha256-+O+DifgDFLg0OEJPdFb6EcgfGmQu/uDycNWsTzDm+pc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # The SCB_AUTO_* display detection uses kscreen-doctor, gdctl, gnome-randr or
+  # wlr-randr. kscreen-doctor and gdctl come with KDE Plasma and GNOME and are
+  # taken from PATH.
+  #
+  # gamescope, gnome-randr and wlr-randr are appended to PATH as fallbacks, so
+  # copies already in PATH take precedence, e.g. the capSysNice gamescope
+  # wrapper of the NixOS `programs.gamescope` module.
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/scopebuddy $out/bin/scopebuddy
+    wrapProgram $out/bin/scopebuddy \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gawk
+          gnugrep
+          gnused
+          jq
+          perl
+          procps
+        ]
+      } \
+      --suffix PATH : ${
+        lib.makeBinPath (
+          lib.optional withGamescope gamescope
+          ++ lib.optional withGnomeRandr gnome-randr
+          ++ lib.optional withWlrRandr wlr-randr
+        )
+      }
+    ln -s scopebuddy $out/bin/scb
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manager script to make gamescope easier to use on the desktop";
+    homepage = "https://github.com/OpenGamingCollective/ScopeBuddy";
+    changelog = "https://github.com/OpenGamingCollective/ScopeBuddy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    mainProgram = "scopebuddy";
+    maintainers = with lib.maintainers; [ ilkecan ];
+    platforms = lib.platforms.linux;
+  };
+})
