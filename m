From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hound: add passthru.tests
Date: Sun, 23 Oct 2022 02:43:41 +0000
Message-ID: <197309.patch.e9b34e0de8e9@nixpkgs.nixlore.dev>
In-Reply-To: <197309@nixpkgs.nixlore.dev>
References: <197309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197309/commits/e9b34e0de8e9e43420177cfca01a96a79693d0a9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hound/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/misc/hound/default.nix b/pkgs/development/tools/misc/hound/default.nix
index ff9253e4b039..4c186ca35404 100644
--- a/pkgs/development/tools/misc/hound/default.nix
+++ b/pkgs/development/tools/misc/hound/default.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , mercurial
 , git
+, nixosTests
 }:
 
 buildGoModule rec {
@@ -28,6 +29,8 @@ buildGoModule rec {
     wrapProgram $out/bin/houndd --prefix PATH : ${lib.makeBinPath [ mercurial git ]}
   '';
 
+  passthru.tests = { inherit (nixosTests) hound; };
+
   meta = with lib; {
     inherit (src.meta) homepage;
     description = "Lightning fast code searching made easy";
