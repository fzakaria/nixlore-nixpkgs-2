From: "apathyspace" <101215212+apathyspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i2pd: update addressbook subscriptions
Date: Mon, 04 Apr 2022 01:32:47 +0000
Message-ID: <167109.patch.2f465e3e8d1a@nixpkgs.nixlore.dev>
In-Reply-To: <167109@nixpkgs.nixlore.dev>
References: <167109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167109/commits/2f465e3e8d1ac9c5fb7b636a14d9700e05a3108a
X-GitHub-Login: apathyspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the upstream update in the default PurpleI2P/i2pd addressbook subscriptions from 2021-01-27 commit 7c8280934a7a25db6ac802cffdeab4f2f8470b77
---
 nixos/modules/services/networking/i2pd.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 34fda57b23d2..849160da21ca 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -446,7 +446,7 @@ in
 
      addressbook.defaulturl = mkOption {
         type = types.str;
-        default = "http://joajgazyztfssty4w2on5oaqksz6tqoxbduy553y34mf4byv6gpq.b32.i2p/export/alive-hosts.txt";
+        default = "http://shx5vqsw7usdaunyzr2qmes2fq37oumybpudrd4jjj4e4vk4uusa.b32.i2p/hosts.txt";
         description = ''
           AddressBook subscription URL for initial setup
         '';
@@ -454,7 +454,8 @@ in
      addressbook.subscriptions = mkOption {
         type = with types; listOf str;
         default = [
-          "http://inr.i2p/export/alive-hosts.txt"
+          "http://reg.i2p/hosts.txt"
+          "http://identiguy.i2p/hosts.txt"
           "http://i2p-projekt.i2p/hosts.txt"
           "http://stats.i2p/cgi-bin/newhosts.txt"
         ];
