From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixopsUnstable: Set version to <version>-pre-<commit>
Date: Thu, 03 Mar 2022 11:55:01 +0000
Message-ID: <162612.patch.0bd069dd4172@nixpkgs.nixlore.dev>
In-Reply-To: <162612@nixpkgs.nixlore.dev>
References: <162612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162612/commits/0bd069dd41725c95a85a34e719b0573f1b98d5c9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nixops/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 047a472c3984..79b0a8cbda48 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -18,6 +18,8 @@ let
 
             nixops = super.nixops.overridePythonAttrs (
               old: {
+                version = "${old.version}-pre-${lib.substring 0 7 super.nixops.src.rev}";
+
                 postPatch = ''
                   substituteInPlace nixops/args.py --subst-var version
                 '';
