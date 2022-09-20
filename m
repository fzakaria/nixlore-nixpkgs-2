From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getmail6: Fix FHS reference
Date: Tue, 20 Sep 2022 16:47:59 +0000
Message-ID: <192101.patch.93eae42f02f3@nixpkgs.nixlore.dev>
In-Reply-To: <192101@nixpkgs.nixlore.dev>
References: <192101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192101/commits/93eae42f02f347e7e0540409dd0e7076bd863c07
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/getmail6/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
index 82122b150664..fb14bc8923c0 100644
--- a/pkgs/tools/networking/getmail6/default.nix
+++ b/pkgs/tools/networking/getmail6/default.nix
@@ -23,6 +23,7 @@ python3.pkgs.buildPythonApplication rec {
     # getmail spends a lot of effort to build an absolute path for
     # documentation installation; too bad it is counterproductive now
     sed -e '/datadir or prefix,/d' -i setup.py
+    sed -e 's,/usr/bin/getmail,$(dirname $0)/getmail,' -i getmails
   '';
 
   meta = with lib; {
