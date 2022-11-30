From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mujs: add patch for unannounced stack overflow
Date: Wed, 30 Nov 2022 22:41:05 +0000
Message-ID: <203817.patch.faf60907d8d1@nixpkgs.nixlore.dev>
In-Reply-To: <203817@nixpkgs.nixlore.dev>
References: <203817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203817/commits/faf60907d8d1acb1864622a66ec305d794a57312
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/mujs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/mujs/default.nix b/pkgs/development/interpreters/mujs/default.nix
index 72f6ec3b15a7..3afcd801250d 100644
--- a/pkgs/development/interpreters/mujs/default.nix
+++ b/pkgs/development/interpreters/mujs/default.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
       url = "https://git.ghostscript.com/?p=mujs.git;a=patch;h=edb50ad66f7601ca9a3544a0e9045e8a8c60561f";
       sha256 = "sha256-KHBJlDchrXTmN5vEuyQ+saX12F5hyUlJFguiDsZkGqc=";
     })
+    (fetchpatch {
+      name = "regex-compilation-stack-overflow.patch";
+      url = "https://git.ghostscript.com/?p=mujs.git;a=patch;h=160ae29578054dc09fd91e5401ef040d52797e61";
+      sha256 = "sha256-R0gTPj10fKtHbVe5RM6HNL772hVl9rXylkPw5qQWt0w=";
+    })
   ];
 
   buildInputs = [ readline ];
