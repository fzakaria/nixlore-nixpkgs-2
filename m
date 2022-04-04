From: "ztmr" <1504424+ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] yottadb: add mupip wrapper
Date: Mon, 04 Apr 2022 18:52:08 +0000
Message-ID: <167220.patch.7761e7450290@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/7761e7450290e8b364aca30680aad5e0540cadae
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yottadb/build-from-source.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yottadb/build-from-source.nix b/pkgs/by-name/yo/yottadb/build-from-source.nix
index 8c6ba906d76c..d0fc39bebd7d 100644
--- a/pkgs/by-name/yo/yottadb/build-from-source.nix
+++ b/pkgs/by-name/yo/yottadb/build-from-source.nix
@@ -190,11 +190,19 @@ stdenv.mkDerivation rec {
       --set-default LANG en_US.UTF-8 \
       --set-default LC_ALL en_US.UTF-8
 
+    makeWrapper "$out/dist/mupip" "$out/bin/mupip" \
+      --prefix LD_LIBRARY_PATH ":" "${lib.makeLibraryPath [ icu ]}" \
+      --set-default ydb_dist $out/dist/utf8 \
+      --set-default ydb_chset UTF-8 \
+      --set-default ydb_icu_version $(icu-config --version) \
+      --set-default LANG en_US.UTF-8 \
+      --set-default LC_ALL en_US.UTF-8
+
     cd $out/dist
     ln -rs yottadb mumps
     substitute "${yottadbGde}" gde --replace "@@YDB_PKG_DIR@@" "$out"
     chmod a+x gde
-    for utl in dse ftok gde gtcm_gnp_server gtcm_pkdisp gtcm_play gtcm_server gtcm_shmclean lke mupip semstat2 yottadb mumps ; do
+    for utl in dse ftok gde gtcm_gnp_server gtcm_pkdisp gtcm_play gtcm_server gtcm_shmclean lke semstat2 yottadb mumps ; do
       ln -rs $utl ../bin/
       ln -rs $utl ./utf8/
     done
