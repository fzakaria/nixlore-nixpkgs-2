From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Wed, 24 Aug 2022 15:02:03 +0000
Message-ID: <187884.r1083980813@nixpkgs.nixlore.dev>
In-Reply-To: <187884@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#pullrequestreview-1083980813
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

preConfigure in `perlPackages.DBFile` was inadvertently modified (can't comment inline since the diff is too huge)
```
@@ -6826,13 +6826,13 @@ let
 
     src = fetchurl {
       url = "mirror://cpan/authors/id/P/PM/PMQS/DB_File-1.855.tar.gz";
-      sha256 = "0q599h7g4jkzks5dxf1zifx9k7l9vif26r2dlgkzxkg6bfif5zyr";
+      hash = "sha256-2f/iolvmzf7no01kI1zciZ6Zuos/uN6Knn9K8g5MqWA=";
     };
 
     preConfigure = ''
       cat > config.in <<EOF
       PREFIX = size_t
-      HASH = u_int32_t
+      hash = u_int32_t
       LIB = ${pkgs.db.out}/lib
       INCLUDE = ${pkgs.db.dev}/include
       EOF

```
