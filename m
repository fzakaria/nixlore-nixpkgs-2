From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.httpx-ntlm: fix version specifiers
Date: Tue, 11 Apr 2023 09:20:08 +0000
Message-ID: <225718.patch.ffa1bc28337a@nixpkgs.nixlore.dev>
In-Reply-To: <225718@nixpkgs.nixlore.dev>
References: <225718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225718/commits/ffa1bc28337aa5032584aa4c3bdc3a30446d9c41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-ntlm/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/httpx-ntlm/default.nix b/pkgs/development/python-modules/httpx-ntlm/default.nix
index c23f928d20d7..83d427c73ef1 100644
--- a/pkgs/development/python-modules/httpx-ntlm/default.nix
+++ b/pkgs/development/python-modules/httpx-ntlm/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , httpx
 , pyspnego
 , pythonOlder
@@ -19,6 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-a1a5laZ4tNOtpVDFCK1t2IXWbyJytZMhuad2JtmA52I=";
   };
 
+  patches = [
+    # Update version specifiers, https://github.com/ulodciv/httpx-ntlm/pull/15
+    (fetchpatch {
+      name = "update-version-specifiers.patch";
+      url = "https://github.com/ulodciv/httpx-ntlm/commit/dac67a957c5c23df29d4790ddbc7cc4bccfc0e35.patch";
+      hash = "sha256-YtgRrgGG/x7jvNg+NuQIrkOUdyD6Bk53fRaiXBwiV+o=";
+    })
+  ];
+
   propagatedBuildInputs = [
     httpx
     pyspnego
