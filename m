From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] packet-cli: alias packet-cli as packet
Date: Fri, 07 Aug 2020 05:04:37 +0000
Message-ID: <94847.patch.dc5428e70b0a@nixpkgs.nixlore.dev>
In-Reply-To: <94847@nixpkgs.nixlore.dev>
References: <94847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94847/commits/dc5428e70b0ae9c7470c7d0e44bc0239fd1a4fd4
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/packet-cli/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/packet-cli/default.nix b/pkgs/development/tools/packet-cli/default.nix
index aeb54c2212df..9a716a72eb01 100644
--- a/pkgs/development/tools/packet-cli/default.nix
+++ b/pkgs/development/tools/packet-cli/default.nix
@@ -13,6 +13,10 @@ buildGoModule rec {
 
   vendorSha256 = "1h9p3hrr61hwkhkh4qbw0ld3hd5xi75qm8rwfrpz5z06jba1ll25";
 
+  postInstall = ''
+    ln -s $out/bin/packet-cli $out/bin/packet
+  '';
+
   meta = with stdenv.lib; {
     description = "Official Packet CLI";
     homepage = "https://github.com/packethost/packet-cli";
