From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] mozc: use env.* for exported environment variables
Date: Sun, 27 Aug 2023 03:32:28 +0000
Message-ID: <251706.patch.03b895f24d37@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/03b895f24d372fa66b9a61ee7bb88275d0e1ca20
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index 9759309c78fa6..69d6a3853586b 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -124,8 +124,9 @@ buildBazelPackage {
     cd mozc/src
   '';
 
-  LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
-  LC_ALL = "en_US.UTF-8";
+  # Required so that the ruby scripts can work
+  env.LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
+  env.LC_ALL = "en_US.UTF-8";
 
   inherit bazel;
   removeRulesCC = false;
