From: "Eric Wolf" <ericwolf42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/common/acme/server/*: use X.509 v3 certificate
Date: Sun, 05 Jul 2020 10:01:51 +0000
Message-ID: <92322.patch.d3d51bb759e9@nixpkgs.nixlore.dev>
In-Reply-To: <92322@nixpkgs.nixlore.dev>
References: <92322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92322/commits/d3d51bb759e987e3a9da6a6607fe0567c7bae496
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some tls clients don't accept the server certificate,
if it isn't a X509 v3 certificate.
---
 nixos/tests/common/acme/server/mkcerts.nix    |  15 +-
 .../common/acme/server/snakeoil-certs.nix     | 306 +++++++++---------
 2 files changed, 165 insertions(+), 156 deletions(-)

diff --git a/nixos/tests/common/acme/server/mkcerts.nix b/nixos/tests/common/acme/server/mkcerts.nix
index 2474019cbac3..09bc5dc4ba3b 100644
--- a/nixos/tests/common/acme/server/mkcerts.nix
+++ b/nixos/tests/common/acme/server/mkcerts.nix
@@ -47,19 +47,26 @@ pkgs.runCommand "acme-snakeoil-ca" {
       default_bits = 4096
       prompt = no
       default_md = sha256
-      req_extensions = req_ext
       distinguished_name = dn
       [dn]
       CN = ${fqdn}
-      [req_ext]
-      subjectAltName = DNS:${fqdn}
+    '';
+    v3ExtFile = pkgs.writeText "v3.ext" ''
+      authorityKeyIdentifier=keyid,issuer
+      basicConstraints=CA:FALSE
+      keyUsage = digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment
+      subjectAltName = @alt_names
+      
+      [alt_names]
+      DNS.1 = ${fqdn}
     '';
   in ''
     export OPENSSL_CONF=${lib.escapeShellArg opensslConfig}
     openssl genrsa -out snakeoil.key 4096
     openssl req -new -key snakeoil.key -out snakeoil.csr
     openssl x509 -req -in snakeoil.csr -sha256 -set_serial 666 \
-      -CA ca.pem -CAkey ca.key -out snakeoil.pem -days 36500
+      -CA ca.pem -CAkey ca.key -out snakeoil.pem -days 36500 \
+      -extfile ${lib.escapeShellArg v3ExtFile}
     addpem snakeoil.key ${lib.escapeShellArg fqdn} key
     addpem snakeoil.pem ${lib.escapeShellArg fqdn} cert
   '') domains}
diff --git a/nixos/tests/common/acme/server/snakeoil-certs.nix b/nixos/tests/common/acme/server/snakeoil-certs.nix
index fd537c3260f1..6c4c0318d60f 100644
--- a/nixos/tests/common/acme/server/snakeoil-certs.nix
+++ b/nixos/tests/common/acme/server/snakeoil-certs.nix
@@ -2,170 +2,172 @@
 {
   ca.key = builtins.toFile "ca.key" ''
     -----BEGIN PRIVATE KEY-----
-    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
-    JUsBXFNz132nP4iIr3UKrPedQZijSi4=
+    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
+    RYJO5T7ojHZ4SbTGS9R91L2uua/95JP6
     -----END PRIVATE KEY-----
   '';
   ca.cert = builtins.toFile "ca.cert" ''
     -----BEGIN CERTIFICATE-----
-    MIIFDzCCAvegAwIBAgIUTRDYSWJvmlhwIR3pzVrIQfnboLEwDQYJKoZIhvcNAQEL
-    BQAwFjEUMBIGA1UEAwwLU25ha2VvaWwgQ0EwIBcNMjAwMzIyMjI1NjE3WhgPMjEy
-    MDAyMjcyMjU2MTdaMBYxFDASBgNVBAMMC1NuYWtlb2lsIENBMIICIjANBgkqhkiG
-    9w0BAQEFAAOCAg8AMIICCgKCAgEAwp1WRhJ+vHs15Q1hOYI7Aj6rrUeJ8cP8LyGw
-    MQdlZNlnkOhxr7diXa8+anq9iF3e+mLaUHqnfn33rWi7THhU6/l8vcqhKcdgH75h
-    BHC57olm7FBmc7B8Fu/+JD4ABQcvU8CZ/5PPdpUerkGGtEEt/Ql/OZCzGfy2V1Mg
-    pSAWviMU9TqL5hqjDq+JxgEkUD+nf558p+NSp2rf3bacmmuc4H2MAOmFulMXMsLw
-    UqTDlzNP/NgRWRsgC7d50Pn35q7SnLzI7DSwRWrJVfs2DtTzGy20wlvEpiU44c7m
-    qV7QR67r6HtuNd911pb3D9cpWk8dGpcIkFia9VxDlFixBU4Dk3kcolQ8Q7p6c/u6
-    BnMM3HThvJwoHesNGmGhAs9c70txWE0M/jIqphJMerOG49VPdCNJMFCW3lo46xju
-    2PUKuItfRmnw4O3ADJ/XhwojWzaz4+rf4H2lWwq25Jt2VY5Ly00Npm9pb+/rVYou
-    Odtu4jT7jUupcdhVZa/w14kazlX4IT76DsVH186ICYWS1eGZIvsnGxkGucPGDA2A
-    r+HNPHSgOwGrVYTUutHNc4EDY7lhdwb6HEskshlKJ1U+odQ2JSfWAKoKjaXnYDUf
-    ZKadN+EjIQe3Y/ZXgei0TAPnNXxv0/tZQ25APr6KXqbePt9KA3Ak2HxIn5dR8Kjc
-    P21w5tcCAwEAAaNTMFEwHQYDVR0OBBYEFCIoeYSYjtMiPrmxfHmcrsZkyTpvMB8G
-    A1UdIwQYMBaAFCIoeYSYjtMiPrmxfHmcrsZkyTpvMA8GA1UdEwEB/wQFMAMBAf8w
-    DQYJKoZIhvcNAQELBQADggIBAHPdwOgAxyhIhbqFObNftW8K3sptorB/Fj6jwYCm
-    mHleFueqQnjTHMWsflOjREvQp1M307FWooGj+KQkjwvAyDc/Hmy7WgJxBg9p3vc+
-    /Xf/e7ZfBl8rv7vH8VXW/BC1vVsILdFncrgTrP8/4psV50/cl1F4+nPBiekvvxwZ
-    k+R7SgeSvcWT7YlOG8tm1M3al4F4mWzSRkYjkrXmwRCKAiya9xcGSt0Bob+LoM/O
-    mpDGV/PMC1WAoDc1mMuXN2hSc0n68xMcuFs+dj/nQYn8uL5pzOxpX9560ynKyLDv
-    yOzQlM2VuZ7H2hSIeYOFgrtHJJwhDtzjmUNDQpQdp9Fx+LONQTS1VLCTXND2i/3F
-    10X6PkdnLEn09RiPt5qy20pQkICxoEydmlwpFs32musYfJPdBPkZqZWrwINBv2Wb
-    HfOmEB4xUvXufZ5Ju5icgggBkyNA3PCLo0GZFRrMtvA7i9IXOcXNR+njhKa9246V
-    QQfeWiz05RmIvgShJYVsnZWtael8ni366d+UXypBYncohimyNlAD1n+Bh3z0PvBB
-    +FK4JgOSeouM4SuBHdwmlZ/H0mvfUG81Y8Jbrw0yuRHtuCtX5HpN5GKpZPHDE7aQ
-    fEShVB/GElC3n3DvgK9OJBeVVhYQgUEfJi4rsSxt3cdEI0NrdckUoZbApWVJ3CBc
-    F8Y7
+    MIIFDzCCAvegAwIBAgIUEvnyraxYqSG5zWxMT0uNjqmuGOYwDQYJKoZIhvcNAQEL
+    BQAwFjEUMBIGA1UEAwwLU25ha2VvaWwgQ0EwIBcNMjAwNzA1MDkyMDIzWhgPMjEy
+    MDA2MTEwOTIwMjNaMBYxFDASBgNVBAMMC1NuYWtlb2lsIENBMIICIjANBgkqhkiG
+    9w0BAQEFAAOCAg8AMIICCgKCAgEA0btsa8XMBuyhP3WUVd4rMQfpuzkbP89eMZv8
+    wmpTZzXtHqX13dQbMzdF6869uoy3BnxiTlmocYdgQwVUWqjjjA5c0xKixfJPdhjx
+    KpXwlgMh2V3772d4lKT332IaKyVLCxpx8QGFFA4oL2o6A8gppF4PGpORtAzBXKck
+    PgLf/S2NZihZE8IfsiDn4pi6C6FuoLhGuXXxVbjsIpWvT7OFDMOe4ymuG8BPZw9o
+    ZswYQ71P7rcWozQotXbpiMGd/wHVwt+ctaG3ieo5EkOGcNPMMNyTxfc4KM5JNEj/
+    JrgZ2wtC4bw3/R4zrOa59Y4v8N/u6auXZocl71Cjw3a8oKbjqGx5aJBMh9hrBscf
+    tY/W2v618itzBuh87f0HBOYfIs1HleJc9bIh796WpLKqmt782zJQK1nQuuXbz7kU
+    sSnACfxjnh3ZgDxSuBlBmL1lBgl3zuND1LYDhWbFYRc/ORhwE2bcLyiDdVxlEX8d
+    /S1qs06bAi0i2M9llEki+ZvvWdr/MLJgHH+V1SoqN81ZNTipvk15ceqPqRhN7giz
+    qZfCz6ESROhMDBOGyewpdYWCh0bgoHNYHpUP5E1DquHGHJH4HRZ0X2AJfXFydrDo
+    DKad46Mmf1xIxGS8VUebRYnfsSJSGDZdGPDYQQuUo8eBRI4hPNzGAHTnaZspo0jo
+    tgC6zG0CAwEAAaNTMFEwHQYDVR0OBBYEFHtl2Unp4uF9NAcfrhqu+tTtBJsFMB8G
+    A1UdIwQYMBaAFHtl2Unp4uF9NAcfrhqu+tTtBJsFMA8GA1UdEwEB/wQFMAMBAf8w
+    DQYJKoZIhvcNAQELBQADggIBACCTjFF2MYkWQtGwroNk1CQh0MzslojGtw7JhMNe
+    PIO1ffg32/iqd7gk21eS/1xRfTK1jkXVlQfHHzXtPvkNpAPGar9mfidcZYxRV7IF
+    QjJ1yTCzJ4R1p2XyAAAK8xrcqH2mByd4FWVfixaPLsn43mdQgTvyp4fd8Ylxf+rv
+    PgZfirdzrQo7f8QW/wZCxllPu0hVSyCWjpMnb963hJQ1VT3qVMaN3sFEgRoGIECE
+    mJnl96F/MWNLGDKEOXPoU17vboGLl1CgFMAfsRS0xD1+mRig1QBdPVSsSsBbW47a
+    YEcb2LjURww6HZOp+Mn48Y9ZaVXH5wLvqYCjZPLCazY5Ua4RU7QAr85OdJEN0Mvh
+    axxyz0mHhRX50hucR1dcLmmQ0Cx+UcD2mIX49EmU3E5MxhiJ6+85atz364fKDLdv
+    KfT+SOKG1R8XbUSKcb8PigINvD93afl0A3/OnlC54xFfVMM/9TSsuRQducJpyFSB
+    pmoLZNh67e1mxAXHfqbCpYAtvCaLMBgBtyFT0yLDWCTRXV+qHNgEIe5KFAZJzirA
+    G/+V7wlEpe47Ni+2EpkX77i0tjCCXQqtDeoEO/jSS4SeUGMo8op4QaF0dj2Di3A4
+    nSrmg5toFgJIMyoLEHlBaZrtZxR2cX8v2mJp7VSR8EQYTEKwwZ4maHfo4e+Gx4Bt
+    Pmj4
     -----END CERTIFICATE-----
   '';
   "acme.test".key = builtins.toFile "acme.test.key" ''
     -----BEGIN RSA PRIVATE KEY-----
-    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
+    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
     -----END RSA PRIVATE KEY-----
   '';
   "acme.test".cert = builtins.toFile "acme.test.cert" ''
     -----BEGIN CERTIFICATE-----
-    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
+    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
+    g0lYvxsTWTZbRsDtQ3nk+LDd3kQD142+/SB+a7o=
     -----END CERTIFICATE-----
   '';
 }
