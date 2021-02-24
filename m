From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: fix media refresh
Date: Wed, 24 Feb 2021 18:25:02 +0000
Message-ID: <114266.patch.0daa519acc02@nixpkgs.nixlore.dev>
In-Reply-To: <114266@nixpkgs.nixlore.dev>
References: <114266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114266/commits/0daa519acc028461f3d9e0bd920f168425ebc682
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index 1abedead87d8..4a36b076adee 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation rec {
     fi
     ln -s ${mastodon-assets}/public/assets public/assets
     ln -s ${mastodon-assets}/public/packs public/packs
+    ln -s /var/lib/mastodon/public-system public/system
 
     patchShebangs bin/
     for b in $(ls ${mastodon-gems}/bin/)
