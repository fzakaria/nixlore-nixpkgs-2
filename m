From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby-modules/gem-config/re2: use our re2 instead of vendored
Date: Sat, 30 Sep 2023 05:36:20 +0000
Message-ID: <258148.patch.df8994e84427@nixpkgs.nixlore.dev>
In-Reply-To: <258148@nixpkgs.nixlore.dev>
References: <258148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258148/commits/df8994e8442752a0710be2f274236acab2068f86
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required after 2.0.0

(cherry picked from commit 0d852914e7cc6bd16d3439ffade028eacd7d6e0a)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index a9eb1f96ab84..39b825820b45 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -630,6 +630,9 @@ in
 
   re2 = attrs: {
     buildInputs = [ re2 ];
+    buildFlags = [
+      "--enable-system-libraries"
+    ];
   };
 
   rest-client = attrs: {
