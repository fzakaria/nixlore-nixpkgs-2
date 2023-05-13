From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unit: add ruby 3.2
Date: Sat, 13 May 2023 08:23:39 +0000
Message-ID: <231629.patch.e5aa2e3b301c@nixpkgs.nixlore.dev>
In-Reply-To: <231629@nixpkgs.nixlore.dev>
References: <231629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231629/commits/e5aa2e3b301cb7f3c740f7001fa32c7f5765f510
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/unit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
index 4beeca4bc09a..e1f41f2f6b6b 100644
--- a/pkgs/servers/http/unit/default.nix
+++ b/pkgs/servers/http/unit/default.nix
@@ -8,6 +8,7 @@
 , withPerldevel ? false, perldevel
 , withRuby_3_0 ? false, ruby_3_0
 , withRuby_3_1 ? true, ruby_3_1
+, withRuby_3_2 ? false, ruby_3_2
 , withSSL ? true, openssl ? null
 , withIPv6 ? true
 , withDebug ? false
@@ -50,6 +51,7 @@ in stdenv.mkDerivation rec {
     ++ optional withPerldevel perldevel
     ++ optional withRuby_3_0 ruby_3_0
     ++ optional withRuby_3_1 ruby_3_1
+    ++ optional withRuby_3_2 ruby_3_2
     ++ optional withSSL openssl;
 
   configureFlags = [
@@ -73,6 +75,7 @@ in stdenv.mkDerivation rec {
     ${optionalString withPerldevel  "./configure perl   --module=perldev  --perl=${perldevel}/bin/perl"}
     ${optionalString withRuby_3_0   "./configure ruby   --module=ruby30   --ruby=${ruby_3_0}/bin/ruby"}
     ${optionalString withRuby_3_1   "./configure ruby   --module=ruby31   --ruby=${ruby_3_1}/bin/ruby"}
+    ${optionalString withRuby_3_2   "./configure ruby   --module=ruby32   --ruby=${ruby_3_2}/bin/ruby"}
   '';
 
   passthru.tests.unit-php = nixosTests.unit-php;
