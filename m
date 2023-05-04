From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.django-cacheops: mark as broken
Date: Thu, 04 May 2023 21:58:29 +0000
Message-ID: <229997.patch.2c0229372e69@nixpkgs.nixlore.dev>
In-Reply-To: <229997@nixpkgs.nixlore.dev>
References: <229997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229997/commits/2c0229372e69686c9a42bcd94803f5a2318b084d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not support for funcy > 2
https://github.com/Suor/django-cacheops/issues/454
---
 pkgs/development/python-modules/django-cacheops/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
index 8122af7e28b9..971a65eeb1d5 100644
--- a/pkgs/development/python-modules/django-cacheops/default.nix
+++ b/pkgs/development/python-modules/django-cacheops/default.nix
@@ -58,5 +58,8 @@ buildPythonPackage rec {
     changelog = "https://github.com/Suor/django-cacheops/blob/${version}/CHANGELOG";
     license = licenses.bsd3;
     maintainers = with maintainers; [ onny ];
+    # No support for funcy > 2
+    # https://github.com/Suor/django-cacheops/issues/454
+    broken = true;
   };
 }
