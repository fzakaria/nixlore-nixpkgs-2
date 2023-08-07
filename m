From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] streamdeck-ui: add systemd user service
Date: Mon, 07 Aug 2023 01:15:42 +0000
Message-ID: <247618.patch.a02a5025c1e6@nixpkgs.nixlore.dev>
In-Reply-To: <247618@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618/commits/a02a5025c1e6c4a4891bc2c1b4615120c0170470
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/streamdeck-ui/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
index d80c82ea8988..ea4ca011e2d9 100644
--- a/pkgs/applications/misc/streamdeck-ui/default.nix
+++ b/pkgs/applications/misc/streamdeck-ui/default.nix
@@ -51,6 +51,10 @@ python3Packages.buildPythonApplication rec {
       '';
     in
       ''
+        mkdir -p $out/lib/systemd/user
+        substitute scripts/streamdeck.service $out/lib/systemd/user/streamdeck.service \
+          --replace '<path to streamdeck>' $out/bin/streamdeck
+
         mkdir -p "$out/etc/udev/rules.d"
         cp ${writeText "70-streamdeck.rules" udevRules} $out/etc/udev/rules.d/70-streamdeck.rules
 
