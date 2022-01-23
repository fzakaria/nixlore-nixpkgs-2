From: "divanorama" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add a link to cntr docs in breakpointHook
Date: Sun, 23 Jan 2022 09:59:55 +0000
Message-ID: <156287.patch.4f8211e50724@nixpkgs.nixlore.dev>
In-Reply-To: <156287@nixpkgs.nixlore.dev>
References: <156287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156287/commits/4f8211e50724a1f8fd8a37a731a1ca8c06630438
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For explanation of `cntr attach` vs `cntr exec` and the `/var/lib/cntr` prefix and host vs container filesystems
---
 pkgs/build-support/setup-hooks/breakpoint-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/breakpoint-hook.sh b/pkgs/build-support/setup-hooks/breakpoint-hook.sh
index 6bef786ac3ac..242046140922 100644
--- a/pkgs/build-support/setup-hooks/breakpoint-hook.sh
+++ b/pkgs/build-support/setup-hooks/breakpoint-hook.sh
@@ -4,6 +4,8 @@ breakpointHook() {
 
     echo -e "${red}build failed in ${curPhase} with exit code ${exitCode}${no_color}"
     printf "To attach install cntr and run the following command as root:\n\n"
-    sh -c "echo '   cntr attach -t command cntr-${out}'; while true; do sleep 99999999; done"
+    echo '   cntr attach -t command cntr-${out}'
+    echo 'See more info on cntr at https://github.com/Mic92/cntr#usage'
+    sh -c "while true; do sleep 99999999; done"
 }
 failureHooks+=(breakpointHook)
