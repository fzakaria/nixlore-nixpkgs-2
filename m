From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] nixos/services/printing/cups-pdf: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:13 +0000
Message-ID: <243023.patch.dd31d6f19b70@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/dd31d6f19b70b44910177f08ba07ee022dc1da15
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cups-pdf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
index 12c2eb082e62..b8da30fa7164 100644
--- a/nixos/modules/services/printing/cups-pdf.nix
+++ b/nixos/modules/services/printing/cups-pdf.nix
@@ -13,7 +13,7 @@ let
     name = "${pkgs.cups-pdf-to-pdf.name}-wrapper.sh";
     executable = true;
     destination = "/lib/cups/backend/cups-pdf";
-    checkPhase = ''
+    derivationArgs.installCheckPhase = ''
       ${pkgs.stdenv.shellDryRun} "$target"
       ${lib.getExe pkgs.shellcheck} "$target"
     '';
