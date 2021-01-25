From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] autojump: using shellPkgs framework
Date: Mon, 25 Jan 2021 12:11:08 +0000
Message-ID: <110762.patch.d7cb0ed32dd2@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/d7cb0ed32dd2994bc1314a39d47d851c374d28c1
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/autojump/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/autojump/default.nix b/pkgs/tools/misc/autojump/default.nix
index 47c4cbcb4e74..9b3d614a2ae7 100644
--- a/pkgs/tools/misc/autojump/default.nix
+++ b/pkgs/tools/misc/autojump/default.nix
@@ -21,8 +21,12 @@ stdenv.mkDerivation rec {
     install -Dt "$out/share/bash-completion/completions/" -m444 "$out/share/autojump/autojump.bash"
     install -Dt "$out/share/fish/vendor_conf.d/" -m444 "$out/share/autojump/autojump.fish"
     install -Dt "$out/share/zsh/site-functions/" -m444 "$out/share/autojump/autojump.zsh"
+    ${lib.concatMapStrings (sh:"install -m444 $out/share/autojump/autojump.${sh} $interactiveShellInit_${sh};") shells}
   '';
 
+  outputs = ["out"] ++ (map (sh:"interactiveShellInit_${sh}")shells);
+  shells = [ "bash" "fish" "zsh" ];
+
   meta = with lib; {
     description = "A `cd' command that learns";
     longDescription = ''
