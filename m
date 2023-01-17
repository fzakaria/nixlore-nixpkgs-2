From: "Corbin Simpson" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Explain why unit tests are disabled.
Date: Tue, 17 Jan 2023 19:37:27 +0000
Message-ID: <211269.patch.1f1d1cf5a585@nixpkgs.nixlore.dev>
In-Reply-To: <211269@nixpkgs.nixlore.dev>
References: <211269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211269/commits/1f1d1cf5a5854bf709b8382f138e6f4af329b2c1
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was requested during code review.
---
 pkgs/development/python-modules/yark/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/yark/default.nix b/pkgs/development/python-modules/yark/default.nix
index 3b03b89ce9bf..c9be7901c14a 100644
--- a/pkgs/development/python-modules/yark/default.nix
+++ b/pkgs/development/python-modules/yark/default.nix
@@ -14,6 +14,8 @@ buildPythonPackage rec {
     click colorama flask requests yt-dlp
   ];
 
+  # There aren't any unit tests. If test discovery runs, it will crash, halting the build.
+  # When upstream adds unit tests, please configure them here. Thanks! ~ C.
   doCheck = false;
 
   meta = with lib; {
