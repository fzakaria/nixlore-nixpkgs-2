From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python37Packages.tensorflow: mark broken
Date: Tue, 25 Aug 2020 13:45:51 +0000
Message-ID: <96288.patch.54f625fc0226@nixpkgs.nixlore.dev>
In-Reply-To: <96288@nixpkgs.nixlore.dev>
References: <96288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96288/commits/54f625fc0226a941eb430b7d8ddfe466cace1508
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/1/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/1/default.nix b/pkgs/development/python-modules/tensorflow/1/default.nix
index 4dc5c57070d1..0be063dd4fa7 100644
--- a/pkgs/development/python-modules/tensorflow/1/default.nix
+++ b/pkgs/development/python-modules/tensorflow/1/default.nix
@@ -347,7 +347,10 @@ let
       platforms = with platforms; linux ++ darwin;
       # The py2 build fails due to some issue importing protobuf. Possibly related to the fix in
       # https://github.com/akesandgren/easybuild-easyblocks/commit/1f2e517ddfd1b00a342c6abb55aef3fd93671a2b
-      broken = !(xlaSupport -> cudaSupport) || !isPy3k;
+      # broken = !(xlaSupport -> cudaSupport) || !isPy3k;
+
+      # Marked as broken on 2020-08-25. Will be removed.
+      broken = true;
     };
   };
 
