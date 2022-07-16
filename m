From: "Smaug123" <patrick+github@patrickstevens.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix some curl tests
Date: Sat, 16 Jul 2022 22:30:01 +0000
Message-ID: <181772.patch.bde96a798fd5@nixpkgs.nixlore.dev>
In-Reply-To: <181772@nixpkgs.nixlore.dev>
References: <181772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181772/commits/bde96a798fd5bc2badad0fd1c2e265fd9d7efa94
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.7-bin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/julia/1.7-bin.nix b/pkgs/development/compilers/julia/1.7-bin.nix
index e4a4861f8c7a..246b63c3938f 100644
--- a/pkgs/development/compilers/julia/1.7-bin.nix
+++ b/pkgs/development/compilers/julia/1.7-bin.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation rec {
   preInstallCheck = ''
     # Some tests require read/write access to $HOME.
     export HOME="$TMPDIR"
+    # Libgit2 complains with our custom CA cert
+    export JULIA_SSL_CA_ROOTS_PATH=""
   '';
   installCheckPhase = ''
     runHook preInstallCheck
