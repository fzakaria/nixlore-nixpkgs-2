From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tinyproxy: Fix evaluation
Date: Wed, 12 May 2021 19:42:48 +0000
Message-ID: <122757.patch.ba20ae8053ca@nixpkgs.nixlore.dev>
In-Reply-To: <122757@nixpkgs.nixlore.dev>
References: <122757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122757/commits/ba20ae8053cac213e6df1de81d274859812fc52b
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinyproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tinyproxy/default.nix b/pkgs/tools/networking/tinyproxy/default.nix
index 8e159d563861..6aa05738498b 100644
--- a/pkgs/tools/networking/tinyproxy/default.nix
+++ b/pkgs/tools/networking/tinyproxy/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   # perl is needed for man page generation.
   nativeBuildInputs = [ autoreconfHook perl ];
 
-  configureFlags = optionals withDebug [ "--enable-debug" ]; # Enable debugging support code and methods.
+  configureFlags = lib.optionals withDebug [ "--enable-debug" ]; # Enable debugging support code and methods.
 
   meta = with lib; {
     homepage = "https://tinyproxy.github.io/";
