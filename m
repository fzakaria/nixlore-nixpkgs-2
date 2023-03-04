From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lkl: add note for future update attempts
Date: Sat, 04 Mar 2023 00:05:39 +0000
Message-ID: <219434.patch.dc01a822821a@nixpkgs.nixlore.dev>
In-Reply-To: <219434@nixpkgs.nixlore.dev>
References: <219434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219434/commits/dc01a822821a033f188987a4a861cfe4381914ba
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lkl/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/virtualization/lkl/default.nix b/pkgs/applications/virtualization/lkl/default.nix
index f9b5b7f62695..c7503e789680 100644
--- a/pkgs/applications/virtualization/lkl/default.nix
+++ b/pkgs/applications/virtualization/lkl/default.nix
@@ -6,6 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "lkl";
+
+  # NOTE: pinned to the last known version that doesn't have a hang in cptofs.
+  # Please verify `nix build -f nixos/release-combined.nix nixos.ova` works
+  # before attempting to update again.
+  # ref: https://github.com/NixOS/nixpkgs/pull/219434
   version = "2022-08-08";
 
   outputs = [ "dev" "lib" "out" ];
