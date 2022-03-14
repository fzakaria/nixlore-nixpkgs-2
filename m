From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: fix certificate validation with modified gnutls options
Date: Mon, 14 Mar 2022 17:14:05 +0000
Message-ID: <164134.patch.a731c9b7531f@nixpkgs.nixlore.dev>
In-Reply-To: <164134@nixpkgs.nixlore.dev>
References: <164134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164134/commits/a731c9b7531f36439b39c4923d99a81683b4305d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://weechat.org/doc/security/WSA-2022-1/
---
 pkgs/applications/networking/irc/weechat/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 80f15eeff3c5..e7674a0c316c 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -40,6 +40,18 @@ let
 
       outputs = [ "out" "man" ] ++ map (p: p.name) enabledPlugins;
 
+      patches = [
+        (fetchpatch {
+          # Fix certificate validiation with modified GnuTLS options
+          # https://weechat.org/doc/security/WSA-2022-1/
+          url = "https://github.com/weechat/weechat/commit/600413909804edfd32c53ea3d47db5b6d2871a89.patch";
+          sha256 = "sha256-56m/XoTiQhh2WGCSCdHxuA0bpgOxC6QGKZ25hm7dfdg=";
+          excludes = [
+            "ChangeLog.adoc"
+          ];
+        })
+      ];
+
       cmakeFlags = with lib; [
         "-DENABLE_MAN=ON"
         "-DENABLE_DOC=ON"
