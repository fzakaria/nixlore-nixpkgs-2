From: "Dave Nicponski" <dave.nicponski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabula: pin jre version
Date: Wed, 22 Mar 2023 18:15:44 +0000
Message-ID: <222581.patch.5087747ec43a@nixpkgs.nixlore.dev>
In-Reply-To: <222581@nixpkgs.nixlore.dev>
References: <222581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222581/commits/5087747ec43acf8e245bb8d6b6c75901ba4213b4
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packaged (latest) release of `tabula` is quite old, and bundles a very
old version of `jruby` which is incapable of running on modern JREs.

See https://github.com/tabulapdf/tabula/blob/v1.2.1/.ruby-version#L1 for package version, and
https://github.com/tabulapdf/tabula/blob/master/.ruby-version#L1 for current (but unpackaged)
version.

The `jruby` bug which prevents use on modern JREs was apparently fixed in version 9.2.8.0
---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93ce980bee16..8690021069bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33651,7 +33651,12 @@ with pkgs;
 
   taskjuggler = callPackage ../applications/misc/taskjuggler { };
 
-  tabula = callPackage ../applications/misc/tabula { };
+  tabula = callPackage ../applications/misc/tabula {
+    # Bundled jruby version in "latest" release won't run on modern JRE
+    # https://github.com/jruby/jruby/pull/5731
+    # https://github.com/tabulapdf/tabula/blob/v1.2.1/.ruby-version#L1
+    jre = jre8;
+  };
 
   tabula-java = callPackage ../applications/misc/tabula-java { };
 
