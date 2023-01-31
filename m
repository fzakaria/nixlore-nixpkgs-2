From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python310Packages.dateparser: patch ReDoS
Date: Tue, 31 Jan 2023 19:38:42 +0000
Message-ID: <213836.patch.7ad3c78cf0b6@nixpkgs.nixlore.dev>
In-Reply-To: <213836@nixpkgs.nixlore.dev>
References: <213836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213836/commits/7ad3c78cf0b6472c2acc39741d4024f51c802f7b
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dateparser/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index ca9e2f823748..b6b8d6dede98 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage rec {
 
   patches = [
     ./regex-compat.patch
+    (fetchpatch {
+      name = "prevent-redos-in-spanish-sentence-splitting-regex.patch";
+      url = "https://github.com/scrapinghub/dateparser/pull/1084.patch";
+      hash = "sha256-5dJ4TnrM0Eq9W02GWOTEpRnZzk1QzNQEc7JbEPfDVgY=";
+    })
   ];
 
   postPatch = ''
