From: "Antoine R. Dumont (@ardumont)" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pupnp: Open enableReuseAddr configure option
Date: Tue, 14 Jul 2020 09:08:30 +0000
Message-ID: <93099.patch.8326dc9cff10@nixpkgs.nixlore.dev>
In-Reply-To: <93099@nixpkgs.nixlore.dev>
References: <93099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93099/commits/8326dc9cff1059e31451de4979f13c6b222c5315
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So applications (e.g. gerbera) that needs it can build against it.
---
 pkgs/development/libraries/pupnp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pupnp/default.nix b/pkgs/development/libraries/pupnp/default.nix
index 4930b222d03c..b83a09ba0133 100644
--- a/pkgs/development/libraries/pupnp/default.nix
+++ b/pkgs/development/libraries/pupnp/default.nix
@@ -1,4 +1,5 @@
-{ fetchFromGitHub, stdenv, autoreconfHook, pkg-config }:
+{ fetchFromGitHub, stdenv, autoreconfHook, pkg-config
+, enableReuseAddr ? false }:
 
 stdenv.mkDerivation rec {
   pname = "libupnp";
@@ -14,6 +15,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
+  configureFlags = stdenv.lib.optionals enableReuseAddr "--enable-reuseaddr";
+
   hardeningDisable = [ "fortify" ];
 
   meta = {
