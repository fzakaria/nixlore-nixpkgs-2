From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python310Packages.mitmproxy-wireguard: fix darwin build
Date: Tue, 07 Feb 2023 15:35:24 +0000
Message-ID: <215140.patch.4adc2fdb95e8@nixpkgs.nixlore.dev>
In-Reply-To: <215140@nixpkgs.nixlore.dev>
References: <215140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215140/commits/4adc2fdb95e859153078c389ecbc7dc34c3bd8ad
X-GitHub-Login: simensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mitmproxy-wireguard/default.nix         | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/mitmproxy-wireguard/default.nix b/pkgs/development/python-modules/mitmproxy-wireguard/default.nix
index 3cb3e82b0e07..1fa353260dad 100644
--- a/pkgs/development/python-modules/mitmproxy-wireguard/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-wireguard/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, stdenv
+, darwin
 , pytestCheckHook
 , pythonOlder
 , rustPlatform
@@ -21,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-Oq3jF4XeT58rad0MWmqucZZHVAshhA8PViQ+2Q9Shgc=";
   };
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.libiconv
+    darwin.apple_sdk.frameworks.Security
+  ];
+
   nativeBuildInputs = [
     setuptools-rust
   ] ++ (with rustPlatform; [
