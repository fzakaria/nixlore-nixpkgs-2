From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] h2o: fix etag calculation on symlink paths
Date: Tue, 21 Mar 2023 13:41:59 +0000
Message-ID: <222354.patch.8d06d8ebb4ee@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354/commits/8d06d8ebb4ee5e3588d6c0fc4a2f30ede264c9de
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/h2o/nix-store-etag.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/h2o/nix-store-etag.patch b/pkgs/servers/http/h2o/nix-store-etag.patch
index 066e9a3f261c..cc14898ffba3 100644
--- a/pkgs/servers/http/h2o/nix-store-etag.patch
+++ b/pkgs/servers/http/h2o/nix-store-etag.patch
@@ -71,7 +71,7 @@ index 2ba4679d..452853ca 100644
 +         * it's measurable!) */
 +        char *respath = NULL;
 +        if (strncmp(ref->_path, nix_store_prefix, nix_store_prefix_len) == 0 ||
-+            ((respath = realpath(respath, NULL)) != NULL &&
++             ((respath = realpath(ref->_path, NULL)) != NULL &&
 +             strncmp(respath, nix_store_prefix, nix_store_prefix_len) == 0)) {
 +            const char *path = respath != NULL ? respath : ref->_path;
 +
