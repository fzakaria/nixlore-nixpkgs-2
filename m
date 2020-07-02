From: "Frederick F. Kautz IV" <fkautz@alumni.cmu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purple-matrix: set c compiler to cc, fixes build on osx
Date: Thu, 02 Jul 2020 01:14:27 +0000
Message-ID: <91978.patch.083772d7eeb0@nixpkgs.nixlore.dev>
In-Reply-To: <91978@nixpkgs.nixlore.dev>
References: <91978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91978/commits/083772d7eeb0920191fe6d005d5c0e66dcbb2ffc
X-GitHub-Login: fkautz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Frederick F. Kautz IV <fkautz@alumni.cmu.edu>
---
 .../instant-messengers/pidgin-plugins/purple-matrix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
index 999235314fe6..8fc01c111d24 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-matrix/default.nix
@@ -4,6 +4,8 @@ stdenv.mkDerivation rec {
   pname = "purple-matrix-unstable";
   version = "2019-06-06";
 
+  buildFlags = [ "CC=cc" ];
+
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "purple-matrix";
