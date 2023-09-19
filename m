From: "Jeremy" <jtbx@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Literate: fix build on dub 1.33.0
Date: Tue, 19 Sep 2023 18:46:09 +0000
Message-ID: <256166.patch.9bfc92990ff3@nixpkgs.nixlore.dev>
In-Reply-To: <256166@nixpkgs.nixlore.dev>
References: <256166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256166/commits/9bfc92990ff3a2f6bb27be735f0ea04be344e186
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/literate-programming/Literate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
index 1a71b9bc857f..1aabc4c86b3d 100644
--- a/pkgs/development/tools/literate-programming/Literate/default.nix
+++ b/pkgs/development/tools/literate-programming/Literate/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ ldc dub ];
 
+  HOME = "home";
+
   installPhase = "install -D bin/lit $out/bin/lit";
 
   meta = with lib; {
