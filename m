From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfssl: add patch for CVE-2023-3724
Date: Mon, 31 Jul 2023 22:53:29 +0000
Message-ID: <246451.patch.13079f1cf1af@nixpkgs.nixlore.dev>
In-Reply-To: <246451@nixpkgs.nixlore.dev>
References: <246451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246451/commits/13079f1cf1af0b173196837766ab5e3d61716293
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wolfssl/5.5.4-CVE-2023-3724.patch         | 40 +++++++++++++++++++
 .../development/libraries/wolfssl/default.nix |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/wolfssl/5.5.4-CVE-2023-3724.patch

diff --git a/pkgs/development/libraries/wolfssl/5.5.4-CVE-2023-3724.patch b/pkgs/development/libraries/wolfssl/5.5.4-CVE-2023-3724.patch
new file mode 100644
index 000000000000..dc057a5b5deb
--- /dev/null
+++ b/pkgs/development/libraries/wolfssl/5.5.4-CVE-2023-3724.patch
@@ -0,0 +1,40 @@
+based on upstream 00f1eddee429ff51390b20caadd2eb6afe51e1aa with
+minor adjustments to apply to 5.5.4
+
+diff --git a/src/tls.c b/src/tls.c
+index 27c1002b2..f8a9aaa48 100644
+--- a/src/tls.c
++++ b/src/tls.c
+@@ -8346,6 +8346,9 @@ static int TLSX_KeyShare_Parse(WOLFSSL* ssl, const byte* input, word16 length,
+         if (!WOLFSSL_NAMED_GROUP_IS_PQC(group))
+ #endif
+             ret = TLSX_KeyShare_Use(ssl, group, 0, NULL, NULL);
++
++        if (ret == 0)
++            ssl->session->namedGroup = ssl->namedGroup = group;
+     }
+     else {
+         /* Not a message type that is allowed to have this extension. */
+diff --git a/src/tls13.c b/src/tls13.c
+index 42eb7ffce..194870a69 100644
+--- a/src/tls13.c
++++ b/src/tls13.c
+@@ -4725,8 +4725,18 @@ int DoTls13ServerHello(WOLFSSL* ssl, const byte* input, word32* inOutIdx,
+         }
+ #endif
+ 
++        /* sanity check on PSK / KSE */
++        if (
++    #if defined(HAVE_SESSION_TICKET) || !defined(NO_PSK)
++            ssl->options.pskNegotiated == 0 &&
++    #endif
++            ssl->session->namedGroup == 0) {
++            return EXT_MISSING;
++        }
++
+         ssl->keys.encryptionOn = 1;
+         ssl->options.serverState = SERVER_HELLO_COMPLETE;
++
+     }
+     else {
+         ssl->options.tls1_3 = 1;
diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
index b77ec4d3c4a8..314a5a01a50b 100644
--- a/pkgs/development/libraries/wolfssl/default.nix
+++ b/pkgs/development/libraries/wolfssl/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-sR/Gjk50kLej5oJzDH1I6/V+7OIRiwtyeg5tEE3fmHk=";
   };
 
+  patches = [
+    ./5.5.4-CVE-2023-3724.patch
+  ];
+
   postPatch = ''
     patchShebangs ./scripts
     # ocsp tests require network access
