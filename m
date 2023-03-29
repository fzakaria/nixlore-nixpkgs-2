From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-hypervisor-firmware: check if path exists
Date: Wed, 29 Mar 2023 09:07:40 +0000
Message-ID: <223716.patch.6534a3aeaade@nixpkgs.nixlore.dev>
In-Reply-To: <223716@nixpkgs.nixlore.dev>
References: <223716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223716/commits/6534a3aeaade8137ed189b684d3d1ca1a9af6977
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/rust-hypervisor-firmware/default.nix      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
index a4ab7c0805c8..42cc3ab07a88 100644
--- a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
+++ b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
@@ -11,6 +11,11 @@ let
 
   target = ./. + "/${arch}-unknown-none.json";
 
+in
+
+assert lib.assertMsg (builtins.pathExists target) "Target spec not found";
+
+let
   cross = import ../../../.. {
     system = hostPlatform.system;
     crossSystem = lib.systems.examples."${arch}-embedded" // {
