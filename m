From: "Pranay Sashank" <pranaysashank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insomnia: Add gappsWrapperArgs to wrapProgram
Date: Thu, 16 Mar 2023 07:42:42 +0000
Message-ID: <221441.patch.afd35a40e70a@nixpkgs.nixlore.dev>
In-Reply-To: <221441@nixpkgs.nixlore.dev>
References: <221441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221441/commits/afd35a40e70a0f6ad635c72d10254f54068dd00a
X-GitHub-Login: pranaysashank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without wrapping insomnia with `gappsWrapperArgs`, importing from file
crashes the application with an error about
gsettings-desktop-schemas. In an earlier attempt, I unset the variable
`dontWrapGApps = true` but that caused insomnia to be wrapped twice
because of the usage of `wrapProgram` in `preFixup`.
---
 pkgs/development/web/insomnia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
index 8c6c2c73c2ca..ada97c3efbc6 100644
--- a/pkgs/development/web/insomnia/default.nix
+++ b/pkgs/development/web/insomnia/default.nix
@@ -81,7 +81,7 @@ in stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
-    wrapProgram "$out/bin/insomnia" --prefix LD_LIBRARY_PATH : ${runtimeLibs}
+    wrapProgram "$out/bin/insomnia" "''${gappsWrapperArgs[@]}" --prefix LD_LIBRARY_PATH : ${runtimeLibs}
   '';
 
   meta = with lib; {
