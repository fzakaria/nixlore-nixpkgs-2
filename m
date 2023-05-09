From: "xfnw" <xfnw@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataset: mark as broken
Date: Tue, 09 May 2023 21:51:48 +0000
Message-ID: <230964.patch.d6ba3f319c7a@nixpkgs.nixlore.dev>
In-Reply-To: <230964@nixpkgs.nixlore.dev>
References: <230964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230964/commits/d6ba3f319c7ad2444cc13a0251508aac75714f36
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dataset depends on versions of SQLAlchemy older than what nixpkgs
provides. see https://github.com/pudo/dataset/issues/411
---
 pkgs/development/python-modules/dataset/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
index d437c5794feb..a3f2d67d35a7 100644
--- a/pkgs/development/python-modules/dataset/default.nix
+++ b/pkgs/development/python-modules/dataset/default.nix
@@ -37,5 +37,8 @@ buildPythonPackage rec {
     homepage = "https://dataset.readthedocs.io";
     license = licenses.mit;
     maintainers = with maintainers; [ xfnw ];
+    # SQLAlchemy >= 2.0.0 is unsupported
+    # https://github.com/pudo/dataset/issues/411
+    broken = true;
   };
 }
