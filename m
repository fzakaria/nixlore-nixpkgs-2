From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] keytar: Fix pkg-config invocation in cross-compiling
Date: Wed, 05 Jul 2023 15:34:25 +0000
Message-ID: <241710.patch.d6c44140a393@nixpkgs.nixlore.dev>
In-Reply-To: <241710@nixpkgs.nixlore.dev>
References: <241710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241710/commits/d6c44140a3939af03c66c06693e2bd0efd894cf0
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/element/keytar/default.nix    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/default.nix b/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
index 84196371be3a..beba013f4149 100644
--- a/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
+++ b/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
@@ -15,6 +15,8 @@ in stdenv.mkDerivation rec {
     hash = pinData.srcHash;
   };
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
     nodejs python3 pkg-config
     npmHooks.npmConfigHook
