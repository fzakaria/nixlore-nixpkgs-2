From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dbus-cpp: Disable tests
Date: Fri, 13 Oct 2023 20:51:27 +0000
Message-ID: <260941.patch.99202824be73@nixpkgs.nixlore.dev>
In-Reply-To: <260941@nixpkgs.nixlore.dev>
References: <260941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260941/commits/99202824be73c502945b3fdbd651f724a2361671
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seem very flaky on some systems / for some ppl. Consistently fail on OfBorg ARM CI, past reports of
sporadic test failures on amd64. Not sure if due to weak systems or DBus weirdness. Disabling for now.
---
 pkgs/by-name/db/dbus-cpp/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus-cpp/package.nix b/pkgs/by-name/db/dbus-cpp/package.nix
index 1aa09505c8df..6ad4c355b6ad 100644
--- a/pkgs/by-name/db/dbus-cpp/package.nix
+++ b/pkgs/by-name/db/dbus-cpp/package.nix
@@ -94,9 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DDBUS_CPP_ENABLE_DOC_GENERATION=ON"
   ];
 
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  # Too flaky on ARM CI & for some amd64 users
+  doCheck = false;
 
-  # DBus mess, hoping this fixes occational flakiness
+  # DBus, parallelism messes with communication
   enableParallelChecking = false;
 
   preFixup = ''
