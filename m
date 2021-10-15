From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] goocanvas.updateScript: freeze ABI at 1.0
Date: Fri, 15 Oct 2021 04:19:46 +0000
Message-ID: <141704.patch.9a10d4ac722c@nixpkgs.nixlore.dev>
In-Reply-To: <141704@nixpkgs.nixlore.dev>
References: <141704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141704/commits/9a10d4ac722cc0b4bad0e3675da7efe9bd1ef549
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also correct the version policy.
---
 pkgs/development/libraries/goocanvas/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/goocanvas/default.nix b/pkgs/development/libraries/goocanvas/default.nix
index 1bc763349a86..03268fb024c6 100644
--- a/pkgs/development/libraries/goocanvas/default.nix
+++ b/pkgs/development/libraries/goocanvas/default.nix
@@ -15,7 +15,8 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
-      versionPolicy = "none";
+      versionPolicy = "odd-unstable";
+      freeze = true;
     };
   };
 
