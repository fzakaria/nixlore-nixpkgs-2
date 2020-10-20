From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] libical: skip timezone tests
Date: Tue, 20 Oct 2020 19:25:31 +0000
Message-ID: <101207.patch.9c5154b5aaee@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207/commits/9c5154b5aaee073eeca7f94359d69c93d4dbf5b3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are incompatible with tzdata2020c.

There are still some other failing tests but I am not sure if they are also due to timezones.
---
 pkgs/development/libraries/libical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
index c03367da97ba..5741a121c463 100644
--- a/pkgs/development/libraries/libical/default.nix
+++ b/pkgs/development/libraries/libical/default.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     runHook preInstallCheck
 
     export TZDIR=${tzdata}/share/zoneinfo
-    ctest --output-on-failure
+    ctest --output-on-failure --exclude-regex 'timezones|libical-glib-array|libical-glib-component|libical-glib-timezone'
 
     runHook postInstallCheck
   '';
