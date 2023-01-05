From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lima-bin: do not strip binary on darwin to keep entitlements
Date: Thu, 05 Jan 2023 14:11:51 +0000
Message-ID: <209171.patch.ece8915cf954@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171/commits/ece8915cf9548664d98f1fe4b4cc82afb20a97a7
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lima/bin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/lima/bin.nix b/pkgs/applications/virtualization/lima/bin.nix
index 3372a072f136..86b49c5a1eb6 100644
--- a/pkgs/applications/virtualization/lima/bin.nix
+++ b/pkgs/applications/virtualization/lima/bin.nix
@@ -70,6 +70,10 @@ stdenvNoCC.mkDerivation {
     USER=nix $out/bin/limactl validate $out/share/lima/examples/experimental/vz.yaml
   '';
 
+  # Stripping removes entitlements of the binary on Darwin making it non-operational.
+  # Therefore, disable stripping on Darwin.
+  dontStrip = stdenvNoCC.isDarwin;
+
   passthru.updateScript =
     let
       lima-bin = builtins.toString ./bin.nix;
