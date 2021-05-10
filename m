From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: fix themes and icon handling
Date: Mon, 10 May 2021 21:25:43 +0000
Message-ID: <122491.patch.aacc6f2e1b41@nixpkgs.nixlore.dev>
In-Reply-To: <122491@nixpkgs.nixlore.dev>
References: <122491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122491/commits/aacc6f2e1b41bedad577f2830bb3ba26eab74700
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also enables the pulseaudio feature
---
 pkgs/applications/window-managers/i3/status-rust.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
index 6ee1be412625..7a58db2bbd91 100644
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ b/pkgs/applications/window-managers/i3/status-rust.nix
@@ -30,8 +30,19 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [
     "--features=notmuch"
     "--features=maildir"
+    "--features=pulseaudio"
   ];
 
+  prePatch = ''
+    substituteInPlace src/util.rs \
+      --replace "/usr/share/i3status-rust" "$out/share"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -R files/* $out/share
+  '';
+
   postFixup = ''
     wrapProgram $out/bin/i3status-rs --prefix PATH : "${ethtool}/bin"
   '';
