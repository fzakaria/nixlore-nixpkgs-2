From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plib: patch for CVE-2021-38714
Date: Mon, 10 Oct 2022 08:38:00 +0000
Message-ID: <195336.patch.b2f0054dd0a8@nixpkgs.nixlore.dev>
In-Reply-To: <195336@nixpkgs.nixlore.dev>
References: <195336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195336/commits/b2f0054dd0a8644956b5cf27e132eb06d696237a
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/plib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/plib/default.nix b/pkgs/development/libraries/plib/default.nix
index da95f9ef698c..49c50ed7bdc5 100644
--- a/pkgs/development/libraries/plib/default.nix
+++ b/pkgs/development/libraries/plib/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
       url = "https://sources.debian.net/data/main/p/plib/1.8.5-7/debian/patches/05_CVE-2012-4552.diff";
       sha256 = "0b6cwdwii5b5vy78sbw5cw1s96l4jyzr4dk69v63pa0wwi2b5dki";
     })
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/p/plib/1.8.5-13/debian/patches/08_CVE-2021-38714.patch";
+      sha256 = "sha256-3f1wZn0QqK/hPWCg1KEzbB95IGoxBjLZoCOFlW98t5w=";
+    })
   ];
 
   propagatedBuildInputs = [
