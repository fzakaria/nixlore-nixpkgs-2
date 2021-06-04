From: "p3psi" <43925055+p3psi-boo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/variety/default.nix
Date: Fri, 04 Jun 2021 12:21:32 +0000
Message-ID: <125660.patch.cf69e3dc605b@nixpkgs.nixlore.dev>
In-Reply-To: <125660@nixpkgs.nixlore.dev>
References: <125660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125660/commits/cf69e3dc605b2d213989c4e339459ed3ad3575e8
X-GitHub-Login: p3psi-boo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/variety/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/variety/default.nix b/pkgs/applications/misc/variety/default.nix
index c9e3a86487d9..5e7765a16fde 100644
--- a/pkgs/applications/misc/variety/default.nix
+++ b/pkgs/applications/misc/variety/default.nix
@@ -32,7 +32,9 @@ buildPythonApplication rec {
 
   doCheck = false;
 
-  postInstall = "wrapProgram $out/bin/variety --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/";
+  postInstall = ''
+    wrapProgram $out/bin/variety --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/
+  '';
 
   prePatch = ''
     substituteInPlace variety_lib/varietyconfig.py \
