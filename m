From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] nixos/doc/writing-nixos-test: Improve section about matrix module
Date: Mon, 06 Jun 2022 14:17:15 +0000
Message-ID: <176557.patch.6821d6e46586@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/6821d6e46586b01f8224f988cd8df650084671f8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/development/writing-nixos-tests.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 6727070df397..81aed499f504 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -523,17 +523,17 @@ It has picked up on the `matrix` and only returns the derivations constructed fo
 
 The test related options such as `nodes` at the root of the test configuration still exist there, but are not demanded by `runTest`, so only their copies at each of the choices are evaluated. Hence, the "root" can see the consequences of the choices.
 
-However, some variations aren't simply parametric, but require specific configuration for some choices.
-This can be added in the `module` option:
+Some variations aren't simply parametric, but require specific configuration for some choices.
+These can be added in the `module` submodule:
 
 ```nix
 { lib, setup, ... }: {
-  matrix.backend.choice.smtp.module = { ... }: {
+  matrix.backend.choice.smtp.module = { lib, setup, ... }: {
     defaults.services.foo.backend = "smtp";
     nodes.smtpserver = { … };
     _module.args.setup = "";
   };
-  matrix.backend.choice.rest.module = { ... }: {
+  matrix.backend.choice.rest.module = { lib, setup, ... }: {
     _module.args.setup = ''
       # extra setup for the rest backend
     '';
