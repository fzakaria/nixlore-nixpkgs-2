From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerc: added PREFIX to makeFlags
Date: Thu, 14 Apr 2022 16:39:59 +0000
Message-ID: <168647.patch.50a3da21cced@nixpkgs.nixlore.dev>
In-Reply-To: <168647@nixpkgs.nixlore.dev>
References: <168647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168647/commits/50a3da21cced929670c8942b116b1749bdb2a95f
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/aerc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
index 6b5ad03366dc..10ea35ebc69b 100644
--- a/pkgs/applications/networking/mailreaders/aerc/default.nix
+++ b/pkgs/applications/networking/mailreaders/aerc/default.nix
@@ -40,6 +40,8 @@ buildGoModule rec {
     substituteAllInPlace doc/aerc-config.5.scd
   '';
 
+  makeFlags = [ "PREFIX=$out" ];
+
   pythonPath = [
     python3.pkgs.colorama
   ];
