From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-plus-plus: init at 1.3.3
Date: Sat, 02 Apr 2022 11:33:48 +0000
Message-ID: <162641.c1086620670@nixpkgs.nixlore.dev>
In-Reply-To: <162641@nixpkgs.nixlore.dev>
References: <162641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162641#issuecomment-1086620670
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. I quickly fixed hiredis to build only statically
```diff
diff --git a/pkgs/development/libraries/hiredis/default.nix b/pkgs/development/libraries/hiredis/default.nix
index 2c19c4ae7d0..c5e7e1c51b9 100644
--- a/pkgs/development/libraries/hiredis/default.nix
+++ b/pkgs/development/libraries/hiredis/default.nix
@@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "0a55zk3qrw9yl27i87h3brg2hskmmzbfda77dhq9a4if7y70xnfb";
   };
 
-  PREFIX = "\${out}";
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  # skip shared objects when building statically
+  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
+    sed -i Makefile \
+     -e '/\($(INSTALL)\|ln\) .*$(.*DYLIBNAME)/d' \
+     -e 's/$(.*DYLIBNAME)//g'
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/redis/hiredis";
```

and checked `pkgsStatic.redis-plus-plus` and it works fine.

Can you squash the commits?
