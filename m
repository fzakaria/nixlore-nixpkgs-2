From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] htop.tests.expect: add debug output
Date: Fri, 25 Feb 2022 15:50:32 +0000
Message-ID: <161853.patch.0dc479ecce94@nixpkgs.nixlore.dev>
In-Reply-To: <161853@nixpkgs.nixlore.dev>
References: <161853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161853/commits/0dc479ecce94e136453eda308d4588bae835e603
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/htop/test-with-expect.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/system/htop/test-with-expect.nix b/pkgs/tools/system/htop/test-with-expect.nix
index d162a00ce3a0..ecd7328348cc 100644
--- a/pkgs/tools/system/htop/test-with-expect.nix
+++ b/pkgs/tools/system/htop/test-with-expect.nix
@@ -3,6 +3,8 @@
 let expect-script = writeScript "expect-script" ''
   #!${expect}/bin/expect -f
 
+  exp_internal 1
+
   # Load htop
   spawn htop
   expect "Load average"
