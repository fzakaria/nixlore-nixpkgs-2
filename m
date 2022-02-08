From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Add temporary build step
Date: Tue, 08 Feb 2022 07:26:19 +0000
Message-ID: <158560.patch.ba92a25a15b8@nixpkgs.nixlore.dev>
In-Reply-To: <158560@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560/commits/ba92a25a15b81b20f649d2ad045d7023c47aba3b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 0494b8e77165..50501d32e784 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -258,6 +258,7 @@ let
             # Don't record the configure flags since this causes unnecessary
             # runtime dependencies
             ''
+              set -x
               for i in main/build-defs.h.in scripts/php-config.in; do
                 substituteInPlace $i \
                   --replace '@CONFIGURE_COMMAND@' '(omitted)' \
