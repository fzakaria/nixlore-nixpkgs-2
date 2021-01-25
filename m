From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] zoxide: add shellPkgs
Date: Mon, 25 Jan 2021 12:11:15 +0000
Message-ID: <110762.patch.d5d3e2577c79@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/d5d3e2577c79d912c3adcfc5cfd863bebed68a4e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zoxide/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
index 96c7c29a2d90..d0b948c978e2 100644
--- a/pkgs/tools/misc/zoxide/default.nix
+++ b/pkgs/tools/misc/zoxide/default.nix
@@ -36,7 +36,10 @@ rustPlatform.buildRustPackage rec {
       --bash contrib/completions/zoxide.bash \
       --fish contrib/completions/zoxide.fish \
       --zsh contrib/completions/_zoxide
+    ${lib.concatMapStrings (sh:"$out/bin/zoxide init ${sh} > $interactiveShellInit_${sh};")}
   '';
+  shells = ["bash" "fish" "zsh"];
+  outputs = ["out"] ++ (map (sh:"interactiveShellInit_${sh}") shells);
 
   meta = with lib; {
     description = "A fast cd command that learns your habits";
