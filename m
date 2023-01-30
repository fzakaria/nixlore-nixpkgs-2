From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cinnamon.cinnamon-common: unbreak looking-glass
Date: Mon, 30 Jan 2023 11:45:38 +0000
Message-ID: <213561.patch.7f5ad3e298a3@nixpkgs.nixlore.dev>
In-Reply-To: <213561@nixpkgs.nixlore.dev>
References: <213561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213561/commits/7f5ad3e298a3e83e01f76619d7b65c91182e9922
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported in issue 213728.
ModuleNotFoundError: No module named 'pyinotify'
---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 36f49c828f2a..76d91a2076de 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation rec {
       pycairo
       python3.pkgs.xapp # The scope prefix is required
       pillow
+      pyinotify # for looking-glass
       pytz
       tinycss2
       python-pam
