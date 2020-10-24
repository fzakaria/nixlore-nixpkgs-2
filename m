From: "Alexander Bich" <quyse0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-sans: fix revision
Date: Sat, 24 Oct 2020 19:22:15 +0000
Message-ID: <101586.patch.6078bad0458e@nixpkgs.nixlore.dev>
In-Reply-To: <101586@nixpkgs.nixlore.dev>
References: <101586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101586/commits/6078bad0458e079ca5a2c6d0f26e46fdd722048b
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove URL encoding of revision, it results in double encoding.
---
 pkgs/data/fonts/open-sans/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/open-sans/default.nix b/pkgs/data/fonts/open-sans/default.nix
index e92f75802521..ecca50537f1d 100644
--- a/pkgs/data/fonts/open-sans/default.nix
+++ b/pkgs/data/fonts/open-sans/default.nix
@@ -9,7 +9,7 @@ in fetchFromGitLab {
   domain = "salsa.debian.org";
   owner = "fonts-team";
   repo = "fonts-open-sans";
-  rev = "debian%2F1.11-1"; # URL-encoded form of "debian/1.11-1" tag
+  rev = "debian/1.11-1";
   postFetch = ''
     tar xf $downloadedFile --strip=1
     mkdir -p $out/share/fonts/truetype
