From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib/systems: add `darwinArch`
Date: Tue, 02 Mar 2021 08:24:38 +0000
Message-ID: <114817.patch.1303257d8826@nixpkgs.nixlore.dev>
In-Reply-To: <114817@nixpkgs.nixlore.dev>
References: <114817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114817/commits/1303257d8826681b7c0c122b38bb5bd4a1002aa7
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 1bbe976c4d21..1e38dbf531b1 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -107,6 +107,11 @@ rec {
           powerpc64le = "ppc64le";
         }.${final.parsed.cpu.name} or final.parsed.cpu.name;
 
+      darwinArch = {
+        armv7a  = "armv7";
+        aarch64 = "arm64";
+      }.${final.parsed.cpu.name} or final.parsed.cpu.name;
+
       emulator = pkgs: let
         qemu-user = pkgs.qemu.override {
           smartcardSupport = false;
