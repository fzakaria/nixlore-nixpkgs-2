From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] cinnamon.cinnamon-common: unbreak cinnamon-settings-users
Date: Thu, 08 Jun 2023 11:50:58 +0000
Message-ID: <236641.patch.1e8e84a59fdb@nixpkgs.nixlore.dev>
In-Reply-To: <236641@nixpkgs.nixlore.dev>
References: <236641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236641/commits/1e8e84a59fdbdcb6a053066eb04d5596feb266ac
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ValueError: Namespace Gtk not available
---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index d7583606792a..0e33b9887ede 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -186,6 +186,9 @@ stdenv.mkDerivation rec {
 
     # https://github.com/NixOS/nixpkgs/issues/129946
     patchPythonScript $out/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py
+
+    # Called as `pkexec cinnamon-settings-users.py`.
+    wrapGApp $out/share/cinnamon/cinnamon-settings-users/cinnamon-settings-users.py
   '';
 
   passthru = {
