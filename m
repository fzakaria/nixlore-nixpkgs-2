From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_Fix_redbug_build_error_with_Erlang/OTP_=E2=89=A5_25?=
Date: Wed, 24 Aug 2022 14:31:24 +0000
Message-ID: <188182.patch.682e6b0f9e94@nixpkgs.nixlore.dev>
In-Reply-To: <188182@nixpkgs.nixlore.dev>
References: <188182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188182/commits/682e6b0f9e94d158be1818ffc882faf88d561b9b
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/erlang-ls/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
index a2739e4b6f6f..4bd4a43b7832 100644
--- a/pkgs/development/beam-modules/erlang-ls/default.nix
+++ b/pkgs/development/beam-modules/erlang-ls/default.nix
@@ -11,6 +11,9 @@ let
       proper = super.proper.overrideAttrs (_: {
         configurePhase = "true";
       });
+      redbug = super.redbug.overrideAttrs (_: {
+        patchPhase = "sed -i 's/, warnings_as_errors//' rebar.config";
+      });
     });
   };
 in
