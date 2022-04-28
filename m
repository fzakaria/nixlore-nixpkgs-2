From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] osmosdr: reduce runtime closure size
Date: Thu, 28 Apr 2022 19:46:05 +0000
Message-ID: <170811.patch.a85cabe828d0@nixpkgs.nixlore.dev>
In-Reply-To: <170811@nixpkgs.nixlore.dev>
References: <170811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170811/commits/a85cabe828d01c9bfd250bc8b04652f2cb0e9e8b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/gnuradio-modules/osmosdr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
index 326a2b9d9bde..b0c7a43c8e4c 100644
--- a/pkgs/development/gnuradio-modules/osmosdr/default.nix
+++ b/pkgs/development/gnuradio-modules/osmosdr/default.nix
@@ -39,6 +39,8 @@ in mkDerivation {
   inherit version src;
   disabledForGRafter = "3.9";
 
+  outputs = [ "out" "dev" ];
+
   buildInputs = [
     log4cpp
     mpir
