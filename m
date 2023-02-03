From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cinnamon.cinnamon-common: unbreak looking-glass
Date: Fri, 03 Feb 2023 03:45:09 +0000
Message-ID: <214302.patch.042b3c0e9483@nixpkgs.nixlore.dev>
In-Reply-To: <214302@nixpkgs.nixlore.dev>
References: <214302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214302/commits/042b3c0e94836ffe805fd07ec501c0c5867ed320
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported in issue 213728.
ModuleNotFoundError: No module named 'pyinotify'

(cherry picked from commit 7f5ad3e298a3e83e01f76619d7b65c91182e9922)
---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 992555e7cbb7..893647541af0 100644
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
