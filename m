From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autogen: make man output reproducible
Date: Mon, 16 Nov 2020 19:27:02 +0000
Message-ID: <103986.patch.87394df36857@nixpkgs.nixlore.dev>
In-Reply-To: <103986@nixpkgs.nixlore.dev>
References: <103986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103986/commits/87394df36857bd8fd00e03972844d9194c70c244
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man page output embeds the build datetime, injecting some
indeterminism to this otherwise binary reproducible build.

Hardcoding this datetime to timestamp 0 via the MAN_PAGE_DATE env variable.

----

Before:

cat columns.1 | grep "User Commands"
.TH columns 1 "16 Nov 2020" "GNU AutoGen (1.2)" "User Commands"

After:

cat columns.1 | grep "User Commands"
.TH columns 1 "1970-01-01" "GNU AutoGen (1.2)" "User Commands"
---
 pkgs/development/tools/misc/autogen/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
index 87b8bde58add..e2732dd2aeab 100644
--- a/pkgs/development/tools/misc/autogen/default.nix
+++ b/pkgs/development/tools/misc/autogen/default.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "lib" "out" "man" "info" ];
 
+  # Setting the man page date to make the man output binary
+  # reproducible. If we do not set that env variable, we'll end up
+  # with the build datetime in the man output.
+  MAN_PAGE_DATE = "1970-01-01";
+
   nativeBuildInputs = [
     which pkgconfig perl autoreconfHook/*patches applied*/
   ] ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
