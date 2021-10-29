From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-session: give priority to X11 session
Date: Fri, 29 Oct 2021 23:09:12 +0000
Message-ID: <143772.patch.c3690767c773@nixpkgs.nixlore.dev>
In-Reply-To: <143772@nixpkgs.nixlore.dev>
References: <143772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143772/commits/c3690767c7736e7da089efbc0c1ee7185aff5932
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/plasma-workspace/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index 17d4bc15e09e..19bbabb82563 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -75,4 +75,9 @@ mkDerivation {
     ''-DNIXPKGS_START_KDEINIT_WRAPPER="${getLib kinit}/libexec/kf5/start_kdeinit_wrapper"''
     ''-DNIXPKGS_KDEINIT5_SHUTDOWN="${getBin kinit}/bin/kdeinit5_shutdown"''
   ];
+
+  postInstall=''
+    # Horrible hack until Plasma Wayland stabilize
+    substituteInPlace --replace $out/share/xsessions/plasma.desktop "(X11)" ""
+  '';
 }
