From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] make-squashfs: use `__structuredAttrs`
Date: Fri, 03 Feb 2023 14:30:55 +0000
Message-ID: <214373.patch.56226c4674d4@nixpkgs.nixlore.dev>
In-Reply-To: <214373@nixpkgs.nixlore.dev>
References: <214373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214373/commits/56226c4674d43c086ab8cf4e2be8656afcac4918
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easier to enable discarding of references, a feature of Nix
2.14 which requires structured attrs.
---
 nixos/lib/make-squashfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/make-squashfs.nix b/nixos/lib/make-squashfs.nix
index 170d315fb751..d1260a48f229 100644
--- a/nixos/lib/make-squashfs.nix
+++ b/nixos/lib/make-squashfs.nix
@@ -10,6 +10,7 @@
 
 stdenv.mkDerivation {
   name = "squashfs.img";
+  __structuredAttrs = true;
 
   nativeBuildInputs = [ squashfsTools ];
 
