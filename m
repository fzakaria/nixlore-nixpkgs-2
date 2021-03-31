From: "Henry Mortimer" <henry@morti.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pass-import: export PREFIX variable in wrapper
Date: Wed, 31 Mar 2021 13:37:30 +0000
Message-ID: <118143.patch.13ba9fca3b05@nixpkgs.nixlore.dev>
In-Reply-To: <118143@nixpkgs.nixlore.dev>
References: <118143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118143/commits/13ba9fca3b058507835fff45ee7f6047eb776520
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pass-import relies on the PREFIX variable being set. Normally it is
available when the extension is called from pass because pass sources
the extension entry point script. Because of the way the extension gets
wrapped by nix we need to export PREFIX in the wrapper script.
---
 pkgs/tools/security/pass/extensions/import.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pass/extensions/import.nix b/pkgs/tools/security/pass/extensions/import.nix
index fdaaeb10e39b..7724f2a5877a 100644
--- a/pkgs/tools/security/pass/extensions/import.nix
+++ b/pkgs/tools/security/pass/extensions/import.nix
@@ -36,7 +36,8 @@ in stdenv.mkDerivation rec {
       --prefix PYTHONPATH : "$out/${pythonPackages.python.sitePackages}"
     wrapProgram $out/lib/password-store/extensions/import.bash \
       --prefix PATH : "${pythonEnv}/bin" \
-      --prefix PYTHONPATH : "$out/${pythonPackages.python.sitePackages}"
+      --prefix PYTHONPATH : "$out/${pythonPackages.python.sitePackages}" \
+      --run "export PREFIX"
   '';
 
   meta = with lib; {
