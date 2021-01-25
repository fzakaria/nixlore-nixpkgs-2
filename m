From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] mcfly: add shellPkgs
Date: Mon, 25 Jan 2021 12:11:09 +0000
Message-ID: <110762.patch.f3910325765d@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/f3910325765d51d7c17ddf08c4dee5ab29ac38c4
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mcfly/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/mcfly/default.nix b/pkgs/tools/misc/mcfly/default.nix
index bb7ccb375ba1..0ab1e5b584f7 100644
--- a/pkgs/tools/misc/mcfly/default.nix
+++ b/pkgs/tools/misc/mcfly/default.nix
@@ -18,6 +18,9 @@ rustPlatform.buildRustPackage rec {
   '';
 
   cargoSha256 = "sha256-2SKgzVJdtzH9poHx/NJba6+lj/C0PBcEgI/2ITO18Bk=";
+  shells = [ "bash" "fish" "zsh" ];
+  outputs = ["out"] ++ (map (sh:"interactiveShellInit_${sh}") shells);
+  postInstall = lib.concatMapStrings (sh:"$out/bin/mcfly init ${sh} > $interactiveShellInit_${sh};") shells;
 
   meta = with lib; {
     homepage = "https://github.com/cantino/mcfly";
