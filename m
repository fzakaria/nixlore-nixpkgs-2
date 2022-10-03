From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam-modules/rebar3Relx: Make sure executable flag is preserved when copying checkouts
Date: Mon, 03 Oct 2022 18:38:27 +0000
Message-ID: <194270.patch.30b4d26971de@nixpkgs.nixlore.dev>
In-Reply-To: <194270@nixpkgs.nixlore.dev>
References: <194270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194270/commits/30b4d26971ded3655dc805afc7e869c346448896
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/rebar3-release.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index 59771c340295..8a71178ca4f0 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -61,8 +61,10 @@ let
 
       configurePhase = ''
         runHook preConfigure
-        ${lib.optionalString (checkouts != null)
-        "cp --no-preserve=all -R ${checkouts}/_checkouts ."}
+        ${lib.optionalString (checkouts != null) ''
+          cp -R ${checkouts}/_checkouts .
+          chmod -R u+w _checkouts
+        ''}
         runHook postConfigure
       '';
 
