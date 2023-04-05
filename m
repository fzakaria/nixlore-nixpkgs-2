From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd: enableParallelBuilding=true
Date: Wed, 05 Apr 2023 22:52:46 +0000
Message-ID: <224894.patch.63d9771dc44b@nixpkgs.nixlore.dev>
In-Reply-To: <224894@nixpkgs.nixlore.dev>
References: <224894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224894/commits/63d9771dc44b8c842b84934c7d9d8a76c72d855e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/openocd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/embedded/openocd/default.nix b/pkgs/development/embedded/openocd/default.nix
index 4915b6df765b..31e1a1cc3b28 100644
--- a/pkgs/development/embedded/openocd/default.nix
+++ b/pkgs/development/embedded/openocd/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
     map (hardware: "--enable-${hardware}") extraHardwareSupport
   ;
 
+  enableParallelBuilding = true;
+
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isGNU [
     "-Wno-error=cpp"
     "-Wno-error=strict-prototypes" # fixes build failure with hidapi 0.10.0
