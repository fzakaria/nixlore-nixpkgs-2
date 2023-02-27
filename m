From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.shap: mark as broken
Date: Mon, 27 Feb 2023 11:10:11 +0000
Message-ID: <218597.patch.1c5e5f4dffd8@nixpkgs.nixlore.dev>
In-Reply-To: <218597@nixpkgs.nixlore.dev>
References: <218597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218597/commits/1c5e5f4dffd8b4084cd6f45df28c7aaed1ce9be3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No support for scikit-learn > 1.2
https://github.com/slundberg/shap/issues/2866
---
 pkgs/development/python-modules/shap/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index fa79b9e028db..a7c9b139ac5c 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -150,5 +150,8 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ evax ];
     platforms = platforms.unix;
+    # No support for scikit-learn > 1.2
+    # https://github.com/slundberg/shap/issues/2866
+    broken = true;
   };
 }
