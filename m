From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvise: fix `cannot stat 'dist': No such file or directory` build failure
Date: Fri, 16 Sep 2022 08:35:45 +0000
Message-ID: <191461.patch.d4c18f33a943@nixpkgs.nixlore.dev>
In-Reply-To: <191461@nixpkgs.nixlore.dev>
References: <191461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191461/commits/d4c18f33a943dffd21fdb82ad3975024e2960fc9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `cvise` builds on `staging` and `staging-next` as:

    $ nix build --no-link -f. cvise
    ...
    @nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
    pythonOutputDistPhase
    Executing pythonOutputDistPhase
    mv: cannot stat 'dist': No such file or directory

The failure was exposed by https://github.com/NixOS/nixpkgs/pull/190487.
---
 pkgs/development/tools/misc/cvise/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/misc/cvise/default.nix b/pkgs/development/tools/misc/cvise/default.nix
index be4d646a5397..712a48a09d9a 100644
--- a/pkgs/development/tools/misc/cvise/default.nix
+++ b/pkgs/development/tools/misc/cvise/default.nix
@@ -15,6 +15,9 @@
 }:
 
 buildPythonApplication rec {
+  # The package is not compatible with setuptools conventions:
+  # build and install phases are provided by cmake
+  format = "other";
   pname = "cvise";
   version = "2.5.0";
 
