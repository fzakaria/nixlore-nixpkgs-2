From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Wed, 26 May 2021 14:10:42 +0000
Message-ID: <124210.c848802759@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-848802759
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #124497, only the following patch is required to get it to build and run on darwin:

```diff
diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
index 32a21f8..2e09829 100644
--- a/pkgs/servers/http/bozohttpd/default.nix
+++ b/pkgs/servers/http/bozohttpd/default.nix
@@ -65,7 +65,8 @@ stdenv.mkDerivation rec {
     ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
     ++ optional (htpasswdSupport) "-DDO_HTPASSWD";
 
-  _LDADD = [ "-lcrypt" "-lm" ]
+  _LDADD = [ ]
+    ++ optional (stdenv.hostPlatform.libc == "glibc") [ "-lcrypt" "-lm" ]
     ++ optional (luaSupport) "-llua"
     ++ optionals (sslSupport) [ "-lssl" "-lcrypto" ];
   makeFlags = [ "LDADD=$(_LDADD)" "prefix=$(out)" "MANDIR=$(out)/share/man" "BINOWN=" ];
```

We should probably also check compilation with musl, i. e. `pkgsMusl.bozohttpd`.

I suspect some of the `-D` flags we pass are also unnecessary for non-glibc, but they don't hurt either probably.
