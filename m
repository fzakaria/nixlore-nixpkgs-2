From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql80: Can't compile due to 'TRUE' was not declared in this scope
Date: Sat, 13 Mar 2021 00:06:15 +0000
Message-ID: <116121.c797822473@nixpkgs.nixlore.dev>
In-Reply-To: <116121@nixpkgs.nixlore.dev>
References: <116121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116121#issuecomment-797822473
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking online I think it has something to do with **icu**, but not sure.
I tried the following patch:
```
diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index 3dbd84c2a98..9f372077511 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -54,6 +54,7 @@ self = stdenv.mkDerivation rec {
     "-DINSTALL_MYSQLTESTDIR="
     "-DINSTALL_DOCDIR=share/mysql/docs"
     "-DINSTALL_SHAREDIR=share/mysql"
+    "-DU_DEFINE_FALSE_AND_TRUE=1"
   ];
 
   postInstall = ''
```

That did not work.

Looks very similar to the issue described in https://bugs.gentoo.org/759388
