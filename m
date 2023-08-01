From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tpm2-tss: fix build on nix 2.3
Date: Tue, 01 Aug 2023 10:59:13 +0000
Message-ID: <246547.patch.7f08c0bacb3b@nixpkgs.nixlore.dev>
In-Reply-To: <246547@nixpkgs.nixlore.dev>
References: <246547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246547/commits/7f08c0bacb3b13098d99e7a3040d9243c68b80d3
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tpm2-tss/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index f637df891354..b408fdfb94e9 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -68,6 +68,10 @@ stdenv.mkDerivation rec {
       --replace '@PREFIX@' $out/lib
     substituteInPlace ./bootstrap \
       --replace 'git describe --tags --always --dirty' 'echo "${version}"'
+
+    # without this building on nix 2.3 will fail
+    substituteInPlace ./test/integration/main-fapi.c \
+      --replace "/tmp/fapi_tmpdir.XXXXXX" "/build/fapi_tmpdir.XXXXXX"
   '';
 
   configureFlags = lib.optionals doInstallCheck [
