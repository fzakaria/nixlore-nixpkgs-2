From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] resholve-utils: set disallowedReferences for resholve.mkDerivation
Date: Tue, 10 Jan 2023 18:24:24 +0000
Message-ID: <210078.patch.03ab899a4537@nixpkgs.nixlore.dev>
In-Reply-To: <210078@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078/commits/03ab899a453797d599d47391a9c2e5488076ec9e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve-utils.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
index 26bf492d23ab..d308f483458f 100644
--- a/pkgs/development/misc/resholve/resholve-utils.nix
+++ b/pkgs/development/misc/resholve/resholve-utils.nix
@@ -181,6 +181,7 @@ rec {
       src = unresholved;
       inherit version pname;
       buildInputs = [ resholve ];
+      disallowedReferences = [ resholve ];
 
       # retain a reference to the base
       passthru = unresholved.passthru // {
