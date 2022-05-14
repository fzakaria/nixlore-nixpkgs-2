From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xfce4-dev-tools: add hook properly
Date: Sat, 14 May 2022 21:46:05 +0000
Message-ID: <173065.patch.b1fcd4880e60@nixpkgs.nixlore.dev>
In-Reply-To: <173065@nixpkgs.nixlore.dev>
References: <173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173065/commits/b1fcd4880e60c870ac4feb999c8345d5b4bbd44e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh b/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh
index 3abf3172ea66..8ae83f1feef1 100644
--- a/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh
+++ b/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh
@@ -2,7 +2,7 @@ xdtEnvHook() {
     addToSearchPath ACLOCAL_PATH $1/share/aclocal
 }
 
-envHooks+=(xdtEnvHook)
+addEnvHooks "$hostOffset" xdtEnvHook
 
 xdtAutogenPhase() {
     mkdir -p m4
