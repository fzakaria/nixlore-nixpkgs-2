From: "Rebecca Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpodder: add mutagen to propagatedBuildInputs
Date: Thu, 28 Sep 2023 20:23:06 +0000
Message-ID: <257893.patch.2665991874fa@nixpkgs.nixlore.dev>
In-Reply-To: <257893@nixpkgs.nixlore.dev>
References: <257893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257893/commits/2665991874fa47b21fdd0e5f004dcfbd37b6a6e2
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mutagen is an optional dependency, but is needed by the tagging extension. If
it's missing, the extension won't work and you'll get a stack trace about it
every time you run gpodder.
---
 pkgs/applications/audio/gpodder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index 63e122bcf85f..2efba49cab75 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -63,6 +63,7 @@ python3Packages.buildPythonApplication rec {
     eyeD3
     podcastparser
     html5lib
+    mutagen
   ];
 
   makeFlags = [
