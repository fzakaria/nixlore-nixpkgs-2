From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cinnamon.cinnamon-common: unbreak cinnamon-settings-users
Date: Mon, 12 Jun 2023 00:55:08 +0000
Message-ID: <237269.patch.081525136efd@nixpkgs.nixlore.dev>
In-Reply-To: <237269@nixpkgs.nixlore.dev>
References: <237269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237269/commits/081525136efd14a71891c3c2d7a80452920cf87d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ValueError: Namespace Gtk not available

(cherry picked from commit 1e8e84a59fdbdcb6a053066eb04d5596feb266ac)
---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 7e7c786724ad..660585c7e8bc 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -188,6 +188,9 @@ stdenv.mkDerivation rec {
 
     # https://github.com/NixOS/nixpkgs/issues/129946
     patchPythonScript $out/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py
+
+    # Called as `pkexec cinnamon-settings-users.py`.
+    wrapGApp $out/share/cinnamon/cinnamon-settings-users/cinnamon-settings-users.py
   '';
 
   passthru = {
