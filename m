From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtk4: fix build on aarch64-darwin
Date: Mon, 10 Oct 2022 23:51:34 +0000
Message-ID: <195435.patch.9b61ff349a35@nixpkgs.nixlore.dev>
In-Reply-To: <195435@nixpkgs.nixlore.dev>
References: <195435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195435/commits/9b61ff349a355e7f63cfe90d6d86551ec0d76765
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 64e7a745e954..7a6c7813224b 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation rec {
     sassc
     gi-docgen
     libxml2 # for xmllint
+  ] ++ lib.optionals waylandSupport [
     wayland-scanner
   ] ++ setupHooks;
 
