From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] atuin: using shellPkgs framework
Date: Mon, 25 Jan 2021 12:11:07 +0000
Message-ID: <110762.patch.89b654ba5519@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/89b654ba5519347652670de6417223b130e84ca0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/atuin/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
index 907276f30bed..0971fa1556bf 100644
--- a/pkgs/tools/misc/atuin/default.nix
+++ b/pkgs/tools/misc/atuin/default.nix
@@ -25,12 +25,14 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security SystemConfiguration ];
 
+  outputs = [ "out" ] ++ (map (sh: "interactiveShellInit_${sh}") shells);
+  shells = [ "bash" "zsh" "fish" ];
   postInstall = ''
     installShellCompletion --cmd atuin \
-      --bash <($out/bin/atuin gen-completions -s bash) \
-      --fish <($out/bin/atuin gen-completions -s fish) \
-      --zsh <($out/bin/atuin gen-completions -s zsh)
-  '';
+      ${lib.concatMapStrings (sh: " --${sh} <$($out/bin/autin gen-completions -s ${sh})")}
+  '' + lib.concatMapStrings
+    (sh: "$out/bin/atuin init ${sh} > $interactiveShellInit_${sh};")
+    shells;
 
   meta = with lib; {
     description = "Replacement for a shell history which records additional commands context with optional encrypted synchronization between machines";
