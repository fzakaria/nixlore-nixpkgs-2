From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.flax: mark broken
Date: Sun, 05 Feb 2023 14:16:02 +0000
Message-ID: <214758.patch.b200b3f2d713@nixpkgs.nixlore.dev>
In-Reply-To: <214758@nixpkgs.nixlore.dev>
References: <214758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214758/commits/b200b3f2d7130e8002551509e3345891d080ca86
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index f19030782827..304b567170fa 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -87,5 +87,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/flax";
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
+    # Py3.10 requires orbax, tensorstore which needs packaging
+    # Py3.11 requires tensorboard, which is unsupported at py3.11 atm
+    broken = true; # At 2023-02-05
   };
 }
