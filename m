From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] hylafax: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:17 +0000
Message-ID: <146601.patch.4fff16032c89@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/4fff16032c897587b93d3e1042cb785f798f3549
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 nixos/modules/services/networking/hylafax/faxq-wait.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/hylafax/faxq-wait.sh b/nixos/modules/services/networking/hylafax/faxq-wait.sh
index 1826aa30e627..128dc4029c81 100755
--- a/nixos/modules/services/networking/hylafax/faxq-wait.sh
+++ b/nixos/modules/services/networking/hylafax/faxq-wait.sh
@@ -1,4 +1,5 @@
 #! @runtimeShell@ -e
+# shellcheck shell=bash
 
 # skip this if there are no modems at all
 if ! stat -t "@spoolAreaPath@"/etc/config.* >/dev/null 2>&1
