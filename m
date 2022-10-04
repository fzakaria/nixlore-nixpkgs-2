From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.distrax: mark broken
Date: Tue, 04 Oct 2022 14:11:30 +0000
Message-ID: <194429.patch.38a371c58bca@nixpkgs.nixlore.dev>
In-Reply-To: <194429@nixpkgs.nixlore.dev>
References: <194429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194429/commits/38a371c58bcad2f08e99f4b3b15ec67be134a9c9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distrax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index be277f97ba5e..008c479415b4 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -53,5 +53,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/deepmind/distrax";
     license = licenses.asl20;
     maintainers = with maintainers; [ onny ];
+    # 443 unit tests failing, sample:
+    # AttributeError: module 'jax.core' has no attribute 'unitvar'
+    broken = true; # at 2022-10-04
   };
 }
