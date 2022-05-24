From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix evaluation of platform emulator
Date: Tue, 24 May 2022 04:02:34 +0000
Message-ID: <174226.patch.eef4bbd82f4c@nixpkgs.nixlore.dev>
In-Reply-To: <174226@nixpkgs.nixlore.dev>
References: <174226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174226/commits/eef4bbd82f4c2fe108dc68f90a7c5871c768f0f7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 4d5f97aeda0b..d9d0918c1cc6 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -171,7 +171,7 @@ rec {
         wine = (pkgs.winePackagesFor wine-name).minimal;
       in
         if final.parsed.kernel.name == pkgs.stdenv.hostPlatform.parsed.kernel.name &&
-           pkgs.stdenv.hostPlatform.isCompatible final
+           pkgs.stdenv.hostPlatform.canExecute final
         then "${pkgs.runtimeShell} -c '\"$@\"' --"
         else if final.isWindows
         then "${wine}/bin/${wine-name}"
