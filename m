From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.scrapy-fake-useragent: add pythonImportsCheck
Date: Thu, 10 Aug 2023 10:34:22 +0000
Message-ID: <248329.patch.3f7b93f14c4a@nixpkgs.nixlore.dev>
In-Reply-To: <248329@nixpkgs.nixlore.dev>
References: <248329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248329/commits/3f7b93f14c4a8eebf09b14324ab1e5282fe2bacc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scrapy-fake-useragent/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/scrapy-fake-useragent/default.nix b/pkgs/development/python-modules/scrapy-fake-useragent/default.nix
index f81655eca87e..e707981a8ccc 100644
--- a/pkgs/development/python-modules/scrapy-fake-useragent/default.nix
+++ b/pkgs/development/python-modules/scrapy-fake-useragent/default.nix
@@ -40,6 +40,10 @@ buildPythonPackage rec {
     scrapy
   ];
 
+  pythonImportsCheck = [
+    "scrapy_fake_useragent"
+  ];
+
   disabledTests = [
     # AttributeError: 'RetryUserAgentMiddleware' object has no attribute 'EXCEPTIONS_TO_RETRY'
     "test_random_ua_set_on_exception"
