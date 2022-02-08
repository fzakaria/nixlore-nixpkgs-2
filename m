From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.6.4 -> 3.7.0
Date: Tue, 08 Feb 2022 07:20:56 +0000
Message-ID: <158423.c1032286870@nixpkgs.nixlore.dev>
In-Reply-To: <158423@nixpkgs.nixlore.dev>
References: <158423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158423#issuecomment-1032286870
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Postfix 3.7.0 support build with OpenSSL 3.0.0 and PCRE2:
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3978163a631..51e9a352bac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21312,7 +21312,12 @@ with pkgs;

   popa3d = callPackage ../servers/mail/popa3d { };

-  postfix = callPackage ../servers/mail/postfix { };
+  postfix = callPackage ../servers/mail/postfix {
+    openssl = openssl_3_0;
+    pcre = pcre2;
+    cyrus_sasl = cyrus_sasl.override { openssl = openssl_3_0; };
+    openldap = openldap.override { openssl = openssl_3_0; };
+  };

   postfixadmin = callPackage ../servers/postfixadmin { };
```
```
ldd ./result/bin/postfix | grep ssl
        libcrypto.so.3 => /nix/store/jrvavv8r817np5pbs408cczigpyx5hya-openssl-3.0.1/lib/libcrypto.so.3 (0x000060dc003fd000)
        libssl.so.3 => /nix/store/jrvavv8r817np5pbs408cczigpyx5hya-openssl-3.0.1/lib/libssl.so.3 (0x000060dc0034d000)
```
```
ldd ./result/bin/postfix | grep pcre
        libpcre2-8.so.0 => /nix/store/gfwgghgmj3qxg919p0fcsc910vxwp0dv-pcre2-10.37/lib/libpcre2-8.so.0 (0x0000633e72715000)
```
