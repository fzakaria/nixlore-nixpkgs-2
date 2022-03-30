From: "Matt Whiteley" <mattwhiteley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update darwin versions and comment on difference to linux
Date: Wed, 30 Mar 2022 14:57:10 +0000
Message-ID: <166428.patch.df760d5b58e0@nixpkgs.nixlore.dev>
In-Reply-To: <166428@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428/commits/df760d5b58e043507495bf04073ce7e8b1edafbb
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 02a8dc17f3f3..cc875edf3b83 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -33,9 +33,12 @@ let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
 
+  # Zoom versions are released at different times for each platform and linux
+  # is stuck on 5.9.6 until https://github.com/NixOS/nixpkgs/pull/166085 is
+  # merged
   version = {
-    aarch64-darwin = "5.10.1.5839";
-    x86_64-darwin = "5.10.1.5839";
+    aarch64-darwin = "5.10.4.6592";
+    x86_64-darwin = "5.10.4.6592";
     x86_64-linux = "5.9.6.2225";
    }.${system} or throwSystem;
 
