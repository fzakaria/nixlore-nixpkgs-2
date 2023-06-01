From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gettext: don't fetch from mirrors
Date: Thu, 01 Jun 2023 16:42:24 +0000
Message-ID: <235421.patch.ad7f783dc9c8@nixpkgs.nixlore.dev>
In-Reply-To: <235421@nixpkgs.nixlore.dev>
References: <235421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235421/commits/ad7f783dc9c84992fabdc3b0f9719957085032e8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index a8e8fde96f63..f9dd58f0dc18 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "0.21.1";
 
   src = fetchurl {
-    url = "mirror://gnu/gettext/${pname}-${version}.tar.gz";
+    url = "https://ftp.gnu.org/pub/gnu/gettext/${pname}-${version}.tar.gz";
     sha256 = "sha256-6MNlDh2M7odcTzVWQjgsHfgwWL1aEe6FVcDPJ21kbUU=";
   };
   patches = [
