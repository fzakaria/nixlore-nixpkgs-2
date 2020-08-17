From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: prefer VMS with 'big-parallel'
Date: Mon, 17 Aug 2020 23:42:30 +0000
Message-ID: <95721.patch.f4bdf2c862b1@nixpkgs.nixlore.dev>
In-Reply-To: <95721@nixpkgs.nixlore.dev>
References: <95721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95721/commits/f4bdf2c862b1e6c748596688935b4b7374b15c41
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 2429baba4b36..2e7bcad13a91 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -214,6 +214,8 @@ in stdenv.mkDerivation {
     done
   '';
 
+  # prefer high core count VMs for hydra
+  requireSystemFeatures = [ "big-parallel" ];
   inherit (chromium.browser) packageName;
   meta = chromium.browser.meta;
   passthru = {
