From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] firefox: fix parameter of update.nix for ESR version
Date: Sat, 19 Jun 2021 05:12:51 +0000
Message-ID: <127439.patch.69afe83b344e@nixpkgs.nixlore.dev>
In-Reply-To: <127439@nixpkgs.nixlore.dev>
References: <127439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127439/commits/69afe83b344e2bf5ab90817ae82b12fffdbab80e
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6aaaa019ce684fad13f9b239536e04252862980d)
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 75da6459f99c..00e9879cae6d 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -51,6 +51,7 @@ rec {
     };
     updateScript = callPackage ./update.nix {
       attrPath = "firefox-esr-78-unwrapped";
+      versionSuffix = "esr";
       versionKey = "ffversion";
     };
   }
