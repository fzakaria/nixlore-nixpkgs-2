From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use `substituteInPlace` instead of calling sed
Date: Wed, 24 Aug 2022 14:31:25 +0000
Message-ID: <188182.patch.bbe876ee06ec@nixpkgs.nixlore.dev>
In-Reply-To: <188182@nixpkgs.nixlore.dev>
References: <188182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188182/commits/bbe876ee06ec27e3f9e815584c484d5321556dfe
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/erlang-ls/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
index 4bd4a43b7832..9a54ab8445c0 100644
--- a/pkgs/development/beam-modules/erlang-ls/default.nix
+++ b/pkgs/development/beam-modules/erlang-ls/default.nix
@@ -12,7 +12,9 @@ let
         configurePhase = "true";
       });
       redbug = super.redbug.overrideAttrs (_: {
-        patchPhase = "sed -i 's/, warnings_as_errors//' rebar.config";
+        patchPhase = ''
+          substituteInPlace rebar.config --replace ", warnings_as_errors" ""
+          '';
       });
     });
   };
