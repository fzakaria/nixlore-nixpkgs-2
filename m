From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pantheon.switchboard-with-plugs: Set dontMoveSystemdUserUnits
Date: Sun, 13 Dec 2026 09:23:58 +0000
Message-ID: <601757.patch.a0e5cea9ddeb@nixpkgs.nixlore.dev>
In-Reply-To: <601757@nixpkgs.nixlore.dev>
References: <601757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601757/commits/a0e5cea9ddeb5a8be48cfa2e97e40cd05071cc44
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mv: '/nix/store/xxx-switchboard-with-plugs-8.0.3/lib/systemd/user/pantheon-parental-controls-client.service'
and '/nix/store/xxx-switchboard-with-plugs-8.0.3/share/systemd/user/pantheon-parental-controls-client.service'
are the same file
---
 pkgs/desktops/pantheon/apps/switchboard/wrapper.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
index f95d1cdb63cd..4731be6a7607 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
+  # $output/lib/systemd/user is already a symlink
+  dontMoveSystemdUserUnits = true;
+
   preferLocalBuild = true;
   allowSubstitutes = false;
   strictDeps = true;
