From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: disable nfs3.simple
Date: Wed, 02 Mar 2022 09:49:50 +0000
Message-ID: <162469.patch.9b6efccfd762@nixpkgs.nixlore.dev>
In-Reply-To: <162469@nixpkgs.nixlore.dev>
References: <162469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162469/commits/9b6efccfd7620d52ae8a9686a2e95221e795864a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from 56828530275888e4d79ee64f8ff772bdbfe34637
---
 nixos/release-small.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index c2ac4c653ea1..1d51b4e7f28f 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -38,7 +38,8 @@ in rec {
         login
         misc
         nat
-        nfs3
+        # fails with kernel >= 5.15 https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314
+        #nfs3
         openssh
         php
         predictable-interface-names
