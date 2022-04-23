From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger: Don't depend on python3 if usePython is false
Date: Sat, 23 Apr 2022 03:35:25 +0000
Message-ID: <169889.patch.27a57c19c468@nixpkgs.nixlore.dev>
In-Reply-To: <169889@nixpkgs.nixlore.dev>
References: <169889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169889/commits/27a57c19c4687cf3967613d9e96c930179ad0b15
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/ledger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
index 5478382cbd83..0ea9b908ada6 100644
--- a/pkgs/applications/office/ledger/default.nix
+++ b/pkgs/applications/office/ledger/default.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     (boost.override { enablePython = usePython; python = python3; })
-    gmp mpfr libedit python3 gnused
-  ];
+    gmp mpfr libedit gnused
+  ] ++ lib.optional usePython python3;
 
   nativeBuildInputs = [ cmake texinfo ];
 
