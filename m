From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] apache-airflow: mark broken
Date: Mon, 16 May 2022 10:21:45 +0000
Message-ID: <173251.patch.681f4c49e9ca@nixpkgs.nixlore.dev>
In-Reply-To: <173251@nixpkgs.nixlore.dev>
References: <173251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173251/commits/681f4c49e9ca1b71e3580db619c891c07973fcaa
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build and probably won't any time soon, as it still depends on pre-2.0 Flask.
---
 pkgs/development/python-modules/apache-airflow/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
index 948fae7893b8..c753458fb7e7 100644
--- a/pkgs/development/python-modules/apache-airflow/default.nix
+++ b/pkgs/development/python-modules/apache-airflow/default.nix
@@ -243,5 +243,7 @@ buildPythonPackage rec {
     homepage = "https://airflow.apache.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [ bhipple costrouc ingenieroariel ];
+    # requires extremely outdated versions of multiple dependencies
+    broken = true;
   };
 }
