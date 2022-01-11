From: "Alexander Krimm" <A.Krimm@gsi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: remove PyYAML version restriction
Date: Tue, 11 Jan 2022 18:55:29 +0000
Message-ID: <154635.patch.cafdc8d1cd2f@nixpkgs.nixlore.dev>
In-Reply-To: <154635@nixpkgs.nixlore.dev>
References: <154635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154635/commits/cafdc8d1cd2f2e8605766ce68c3bd12310c510ba
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/conan/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index 95994e0924db..41ea5a0e377a 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -99,6 +99,10 @@ in newPython.pkgs.buildPythonApplication rec {
   # Not enabled right now due to time constraints/failing tests that I didn't have time to track down
   doCheck = false;
 
+  postPatch = ''
+    substituteInPlace conans/requirements.txt --replace 'PyYAML>=3.11, <6.0' 'PyYAML>=3.11'
+  '';
+
   meta = with lib; {
     homepage = "https://conan.io";
     description = "Decentralized and portable C/C++ package manager";
