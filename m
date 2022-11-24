From: =?utf-8?q?Adrian_Lucr=C3=A8ce_C=C3=A9leste?= <adrian.lucrece.celeste@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Correct the hash for aarch64 linux
Date: Thu, 24 Nov 2022 20:27:13 +0000
Message-ID: <202733.patch.859a6f235a72@nixpkgs.nixlore.dev>
In-Reply-To: <202733@nixpkgs.nixlore.dev>
References: <202733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202733/commits/859a6f235a727571d99b4ca00f9317a7154ab3a4
X-GitHub-Login: AdrianKoshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/powershell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
index bb1c79b102c0..b181069f8f1b 100644
--- a/pkgs/shells/powershell/default.nix
+++ b/pkgs/shells/powershell/default.nix
@@ -10,7 +10,7 @@ let archString = if stdenv.isAarch64 then "arm64"
     platformSha = if (stdenv.isDarwin && stdenv.isx86_64) then "sha256-U1c44JWhYZbnmQStp6DUDoiOiJ9t9Yd5wgH70p/3Grw="
                      else if (stdenv.isDarwin && stdenv.isAarch64) then "sha256-N9dCP+D3/3lhD23zwXi97JBfSZ9GR8mtXgCR31otS8U="
                      else if (stdenv.isLinux && stdenv.isx86_64) then "sha256-VEPnU/8TW7LysXIRDYO36F6kSPJ8haBZ0EO9SssNwkU="
-                     else if (stdenv.isLinux && stdenv.isAarch64) then "sha256-enjY7yuzuRuZZ5qDBq1uSIf1QJ2xdVoQ8vrbWuPiDs0="
+                     else if (stdenv.isLinux && stdenv.isAarch64) then "sha256-yuUO7ZiurZJ/xksF/hThRL/SnbRubI5KEVPZDH5BRBU="
                      else throw "unsupported platform";
     platformLdLibraryPath = if stdenv.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH"
                      else if stdenv.isLinux then "LD_LIBRARY_PATH"
