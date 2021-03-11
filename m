From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maturinBuildHook: specify python interpreter
Date: Thu, 11 Mar 2021 23:03:40 +0000
Message-ID: <116001.patch.060c68e6aa68@nixpkgs.nixlore.dev>
In-Reply-To: <116001@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001/commits/060c68e6aa681a1adf998aa4d2b25068cb38b297
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 7e2599d92240..a8ca72775806 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -19,6 +19,7 @@ maturinBuildHook() {
         --target @rustTargetPlatformSpec@ \
         --manylinux off \
         --strip \
+        --interpreter $(command -v python) \
         --release \
         ${maturinBuildFlags-}
     )
