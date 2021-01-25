From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] zoxide: fix shellPkgs
Date: Mon, 25 Jan 2021 12:11:22 +0000
Message-ID: <110762.patch.a395d1fa3660@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/a395d1fa36603490ee32968a6bd90e5c6120fe54
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zoxide/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
index d0b948c978e2..5566af71cc22 100644
--- a/pkgs/tools/misc/zoxide/default.nix
+++ b/pkgs/tools/misc/zoxide/default.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage rec {
       --bash contrib/completions/zoxide.bash \
       --fish contrib/completions/zoxide.fish \
       --zsh contrib/completions/_zoxide
-    ${lib.concatMapStrings (sh:"$out/bin/zoxide init ${sh} > $interactiveShellInit_${sh};")}
+    ${lib.concatMapStrings (sh:"$out/bin/zoxide init ${sh} > $interactiveShellInit_${sh};") shells}
   '';
   shells = ["bash" "fish" "zsh"];
   outputs = ["out"] ++ (map (sh:"interactiveShellInit_${sh}") shells);
