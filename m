From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-cli: fix build by re-adding git to nativeCheckInputs
Date: Mon, 13 Feb 2023 22:01:40 +0000
Message-ID: <216233.patch.49c92de87a84@nixpkgs.nixlore.dev>
In-Reply-To: <216233@nixpkgs.nixlore.dev>
References: <216233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216233/commits/49c92de87a84182a683275600047c955e794eea7
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/radicle-cli/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
index f74ae1cf37a3..06836a19b65d 100644
--- a/pkgs/applications/version-management/radicle-cli/default.nix
+++ b/pkgs/applications/version-management/radicle-cli/default.nix
@@ -10,6 +10,7 @@
 , openssl
 , libusb1
 , AppKit
+, git
 , openssh
 }:
 
@@ -50,7 +51,10 @@ rustPlatform.buildRustPackage rec {
     done
   '';
 
-  nativeCheckInputs = [ openssh ];
+  nativeCheckInputs = [
+    git
+    openssh
+  ];
   preCheck = ''
     eval $(ssh-agent)
   '';
