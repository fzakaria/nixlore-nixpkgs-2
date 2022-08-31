From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/62] sqlite-replication: fixup build after d915be48c66
Date: Wed, 31 Aug 2022 10:16:37 +0000
Message-ID: <189097.patch.2168f9454c19@nixpkgs.nixlore.dev>
In-Reply-To: <189097@nixpkgs.nixlore.dev>
References: <189097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189097/commits/2168f9454c1985448079a9c0a3612923ed40883a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It *might* have some vulnerabilities, though.
It seems to be quite an old version.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c2d80ffbd0a..2dce6f6af982 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20824,6 +20824,7 @@ with pkgs;
       rev = "version-${version}";
       sha256 = "1aw1naa5y25ial251f74h039pgcz92p4b3994jvfzqpjlz06qwvw";
     };
+    patches = [];
     nativeBuildInputs = [ tcl ];
     configureFlags = oldAttrs.configureFlags ++ [
       "--enable-replication"
