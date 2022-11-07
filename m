From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchzip: auto generate name from pname-version
Date: Mon, 07 Nov 2022 06:10:05 +0000
Message-ID: <199977.patch.24268b64b064@nixpkgs.nixlore.dev>
In-Reply-To: <199977@nixpkgs.nixlore.dev>
References: <199977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199977/commits/24268b64b064d95131f151ee950cfa6427228915
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 9c08276cdb9b..8605564fc1e5 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -36,7 +36,7 @@ in
 fetchurl ((
   if (pname != "" && version != "") then
     {
-      name = "${name}-${version}";
+      name = "${pname}-${version}";
       inherit pname version;
     }
   else
