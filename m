From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: update readline to 8.1
Date: Tue, 29 Nov 2022 19:44:46 +0000
Message-ID: <203651.patch.61ee9f6a6d6e@nixpkgs.nixlore.dev>
In-Reply-To: <203651@nixpkgs.nixlore.dev>
References: <203651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203651/commits/61ee9f6a6d6e6c1b74036aa053af385d9e6bb9ec
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python interpreter crashes on Darwin when the terminal is resized
when it's built using readline 6.3.
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef8c67911340..fbaf84198edd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15917,7 +15917,11 @@ with pkgs;
     x11Support = true;
   };
 
-  pythonInterpreters = callPackage ./../development/interpreters/python { };
+  pythonInterpreters = callPackage ./../development/interpreters/python {
+    callPackage = newScope {
+      readline = readline81;
+    };
+  };
   inherit (pythonInterpreters) python27 python37 python38 python39 python310 python311 python3Minimal pypy27 pypy39 pypy38 pypy37 rustpython;
 
   # List of extensions with overrides to apply to all Python package sets.
