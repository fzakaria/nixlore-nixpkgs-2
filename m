From: "gounselor" <m.stiller@ymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] daemontools: fix svscanboot PATH variable
Date: Thu, 23 Mar 2023 22:30:40 +0000
Message-ID: <222801.patch.ee1ec9afd1fa@nixpkgs.nixlore.dev>
In-Reply-To: <222801@nixpkgs.nixlore.dev>
References: <222801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222801/commits/ee1ec9afd1fad0042f03122af6b7dc24aa0aa596
X-GitHub-Login: gounselor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The svscanboot script should use the /nix/store/... PATH.
---
 pkgs/tools/admin/daemontools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/admin/daemontools/default.nix b/pkgs/tools/admin/daemontools/default.nix
index f827b1c71a0e..d1689fe4829d 100644
--- a/pkgs/tools/admin/daemontools/default.nix
+++ b/pkgs/tools/admin/daemontools/default.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation rec {
     tar -xz --strip-components=2 -f ${man-pages}
     installManPage daemontools-man/*.8
     install -v -Dm644 daemontools-man/README $man/share/doc/daemontools/README.man
+    # fix svscanboot 
+    sed -i "s_/command/__"                    "$out/bin/svscanboot"
+    sed -i "s_/service_/var/service_g"        "$out/bin/svscanboot"
+    sed -i "s_^PATH=.*_PATH=$out/bin:\$PATH_" "$out/bin/svscanboot"
   '';
 
   # Keep README.man in the man output (see _multioutDocs())
