From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: add update-config script
Date: Mon, 17 May 2021 07:14:26 +0000
Message-ID: <123325.patch.33a5f9c3c901@nixpkgs.nixlore.dev>
In-Reply-To: <123325@nixpkgs.nixlore.dev>
References: <123325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123325/commits/33a5f9c3c901189a05c86817e71676afad97515b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/pipewire/update-config.sh      | 12 ++++++++++++
 pkgs/development/libraries/pipewire/default.nix      |  1 +
 2 files changed, 13 insertions(+)
 create mode 100755 nixos/modules/services/desktops/pipewire/update-config.sh

diff --git a/nixos/modules/services/desktops/pipewire/update-config.sh b/nixos/modules/services/desktops/pipewire/update-config.sh
new file mode 100755
index 000000000000..0a9eede5e6ed
--- /dev/null
+++ b/nixos/modules/services/desktops/pipewire/update-config.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env bash
+
+set -eu -o pipefail
+
+readonly scriptdir nixpkgs expr outputs
+scriptdir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
+nixpkgs="${scriptdir}/../../../../.."
+expr="with import \"${nixpkgs}\" {}; builtins.map (out: pipewire.\${out}) pipewire.outputs"
+mapfile -t outputs < <(nix-build --no-out-link -E "${expr}")
+
+find "${outputs[@]}" -type f -iwholename "*.conf.json" -print0 | \
+    xargs -0 install -m 660 --target-directory "${scriptdir}"
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index b3e740f39c46..036b3b1717d2 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -42,6 +42,7 @@ let
 
   self = stdenv.mkDerivation rec {
     pname = "pipewire";
+    # also run nixos/modules/services/desktops/pipewire/update-config.sh after updating
     version = "0.3.27";
 
     outputs = [
