From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopidy-musicbox-webclient: Slightly refactor
Date: Sun, 25 Dec 2022 22:59:18 +0000
Message-ID: <207749.patch.d7bbbf4b76e6@nixpkgs.nixlore.dev>
In-Reply-To: <207749@nixpkgs.nixlore.dev>
References: <207749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207749/commits/d7bbbf4b76e6cd67f73720bb8aeef1baf768ba0b
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provided description seems intended for the `mopidy-soundcloud`
extension rather than the provided, and the license is incorrect.
Rectified these and provided the project homepage.

Additionally, used the recursive nature of the attrset to slightly
deduplicate information.

Signed-off-by: David Houston <houstdav000@gmail.com>
---
 pkgs/applications/audio/mopidy/musicbox-webclient.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/musicbox-webclient.nix b/pkgs/applications/audio/mopidy/musicbox-webclient.nix
index 65a228b8fd0a..c6893e93eace 100644
--- a/pkgs/applications/audio/mopidy/musicbox-webclient.nix
+++ b/pkgs/applications/audio/mopidy/musicbox-webclient.nix
@@ -6,7 +6,7 @@ pythonPackages.buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "pimusicbox";
-    repo = "mopidy-musicbox-webclient";
+    repo = pname;
     rev = "v${version}";
     sha256 = "1lzarazq67gciyn6r8cdms0f7j0ayyfwhpf28z93ydb280mfrrb9";
   };
@@ -16,8 +16,9 @@ pythonPackages.buildPythonApplication rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "Mopidy extension for playing music from SoundCloud";
-    license = licenses.mit;
+    description = "A Mopidy frontend extension and web client with additional features for Pi MusicBox";
+    homepage = "https://github.com/pimusicbox/mopidy-musicbox-webclient";
+    license = licenses.asl20;
     maintainers = [ maintainers.spwhitt ];
   };
 }
