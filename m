From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aegisub: downgrade ffms dependency to fix build
Date: Mon, 10 May 2021 07:35:37 +0000
Message-ID: <122422.patch.0c4f20a2dfaf@nixpkgs.nixlore.dev>
In-Reply-To: <122422@nixpkgs.nixlore.dev>
References: <122422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122422/commits/0c4f20a2dfaf3a5f4cc74e505add28287d300e50
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f430159438f8..e2bdc681dced 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -725,6 +725,7 @@ in
   aefs = callPackage ../tools/filesystems/aefs { };
 
   aegisub = callPackage ../applications/video/aegisub ({
+    ffms = ffms_2_23;
     wxGTK = wxGTK30;
   } // (config.aegisub or {}));
 
