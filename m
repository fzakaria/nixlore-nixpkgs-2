From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: Fix `nix run nixpkgs#unixtools.<cmd>`
Date: Sun, 27 Mar 2022 03:58:03 +0000
Message-ID: <165910.patch.66994da55803@nixpkgs.nixlore.dev>
In-Reply-To: <165910@nixpkgs.nixlore.dev>
References: <165910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165910/commits/66994da558032c1ac52671bed9d3c4009f528fce
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unixtools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index b7fea20b76bc..0097852c535c 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -21,6 +21,7 @@ let
       manpage = "${getOutput "man" provider}/share/man/man1/${cmd}.1.gz";
     in runCommand "${cmd}-${provider.name}" {
       meta = {
+        mainProgram = cmd;
         priority = 10;
         platforms = lib.platforms.${stdenv.hostPlatform.parsed.kernel.name} or lib.platforms.all;
       };
