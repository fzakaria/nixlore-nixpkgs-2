From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pipewire, nixos/pipewire: improve documentation
Date: Mon, 26 Apr 2021 15:00:38 +0000
Message-ID: <120748.patch.022760535c6f@nixpkgs.nixlore.dev>
In-Reply-To: <120748@nixpkgs.nixlore.dev>
References: <120748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120748/commits/022760535c6fe68e695c41d63863a35d91130e49
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- README.md in the NixOS module is outdated, since now we use the json
files that are generated with spa-json-dump;
- Mention the fact that the NixOS module has to be updated in the
package comments.
---
 nixos/modules/services/desktops/pipewire/README.md | 4 ++--
 pkgs/development/libraries/pipewire/default.nix    | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/README.md b/nixos/modules/services/desktops/pipewire/README.md
index 87288a81cfe1..0f6f9ff09a12 100644
--- a/nixos/modules/services/desktops/pipewire/README.md
+++ b/nixos/modules/services/desktops/pipewire/README.md
@@ -1,6 +1,6 @@
 # Updating
 
 1. Update the version & hash in pkgs/development/libraries/pipewire/default.nix
-2. run `nix build -f /path/to/nixpkgs/checkout pipewire pipewire.mediaSession`
-3. copy all JSON files from result/etc/pipewire and result-mediaSession/etc/pipewire/media-session.d to this directory
+2. run `nix build -f /path/to/nixpkgs/checkout pipewire`
+3. copy all JSON files from result/nix-support/etc/pipewire and result-mediaSession/nix-support/etc/pipewire/media-session.d to this directory, like this: `cp result/nix-support/etc/pipewire/* result-mediaSession/nix-support/etc/pipewire/media-session.d/* .`
 4. add new files to the module config and passthru tests
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 4390bcb79530..e023d28fa5a4 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -42,6 +42,8 @@ let
 
   self = stdenv.mkDerivation rec {
     pname = "pipewire";
+
+    # Don't forget to also update the NixOS module; see <nixpkgs/nixos/modules/services/desktops/pipewire/README.md>
     version = "0.3.26";
 
     outputs = [
