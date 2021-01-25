From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] navi: add shellPkgs
Date: Mon, 25 Jan 2021 12:11:10 +0000
Message-ID: <110762.patch.daebc6b2809c@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/daebc6b2809cdfdef66087a2804da8f8c87bcbd7
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/navi/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
index 30adf58a49fd..743ac71fdb98 100644
--- a/pkgs/applications/misc/navi/default.nix
+++ b/pkgs/applications/misc/navi/default.nix
@@ -20,13 +20,18 @@ rustPlatform.buildRustPackage rec {
   postInstall = ''
     wrapProgram $out/bin/navi \
       --prefix PATH : "$out/bin" \
-      --prefix PATH : ${lib.makeBinPath([ wget ] ++ lib.optionals withFzf [ fzf ])}
+      --prefix PATH : ${lib.makeBinPath([ wget ] ++ lib.optionals withFzf [ fzf ])} \
+      --prefix PATH : ${lib.makeBinPath [ fzf wget ]}
+    ${lib.concatMapStrings (sh:"$out/bin/navi widget ${sh} > $interactiveShellInit_${sh};") shells}
   '';
 
+  shells = [ "bash" "fish" "zsh" ];
+  outputs = ["out"] ++ (map (sh:"interactiveShellInit_${sh}") shells);
+
   checkFlags = [
     # error: Found argument '--test-threads' which wasn't expected, or isn't valid in this context
     "--skip=test_parse_variable_line"
-   ];
+  ];
 
   meta = with lib; {
     description = "An interactive cheatsheet tool for the command-line and application launchers";
