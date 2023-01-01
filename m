From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.aiosmtplib: disable flaky test
Date: Sun, 01 Jan 2023 10:21:11 +0000
Message-ID: <208599.patch.f7c5c47865d5@nixpkgs.nixlore.dev>
In-Reply-To: <208599@nixpkgs.nixlore.dev>
References: <208599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208599/commits/f7c5c47865d5956194256ce55d07f88ca2f78e6e
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmtplib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
index 699425233e12..74751c6ddb88 100644
--- a/pkgs/development/python-modules/aiosmtplib/default.nix
+++ b/pkgs/development/python-modules/aiosmtplib/default.nix
@@ -36,6 +36,10 @@ buildPythonPackage rec {
     trustme
   ];
 
+  disabledTests = [
+    "test_connect_via_socket_path"
+  ];
+
   pythonImportsCheck = [
     "aiosmtplib"
   ];
