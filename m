From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.13.1-1 -> 0.14.1-1
Date: Fri, 20 Jan 2023 10:57:04 +0000
Message-ID: <211010.c1398220445@nixpkgs.nixlore.dev>
In-Reply-To: <211010@nixpkgs.nixlore.dev>
References: <211010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211010#issuecomment-1398220445
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed with this patch:
```diff
diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
index eee9c70fccc..891b72a25d3 100644
--- a/pkgs/tools/backup/mydumper/default.nix
+++ b/pkgs/tools/backup/mydumper/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {

   cmakeFlags = [
     "-DMYSQL_INCLUDE_DIR=${getDev libmysqlclient}/include/mysql"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
   ];

   meta = with lib; {

```
