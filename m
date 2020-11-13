From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/43] hackage2nix: update Haskell package set to Stackage Nightly 2020-11-11
Date: Fri, 13 Nov 2020 21:08:46 +0000
Message-ID: <103740.patch.f74137c76f6e@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740/commits/f74137c76f6eebee3cf52cc5ff441cdf642114d5
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means we'll switch our default compiler from ghc-8.8.4 to 8.10.2.
---
 .../configuration-hackage2nix.yaml            | 1095 +++++++++--------
 1 file changed, 585 insertions(+), 510 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 11bf99d4516c..80d41552f1b2 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -1,37 +1,38 @@
 # pkgs/development/haskell-modules/configuration-hackage2nix.yaml
 
-compiler: ghc-8.8.4
+compiler: ghc-8.10.2
 
 core-packages:
   - array-0.5.4.0
-  - base-4.13.0.0
-  - binary-0.8.7.0
+  - base-4.14.1.0
+  - binary-0.8.8.0
   - bytestring-0.10.10.0
-  - Cabal-3.0.1.0
+  - Cabal-3.2.0.0
   - containers-0.6.2.1
   - deepseq-1.4.4.0
   - directory-1.3.6.0
+  - exceptions-0.10.4
   - filepath-1.4.2.1
-  - ghc-8.8.3
-  - ghc-boot-8.8.3
-  - ghc-boot-th-8.8.3
+  - ghc-8.10.2
+  - ghc-boot-8.10.2
+  - ghc-boot-th-8.10.2
   - ghc-compact-0.1.0.0
-  - ghc-heap-8.8.3
-  - ghc-prim-0.5.3
-  - ghci-8.8.3
-  - haskeline-0.7.5.0
-  - hpc-0.6.0.3
-  - integer-gmp-1.0.2.0
-  - libiserv-8.8.3
+  - ghc-heap-8.10.2
+  - ghc-prim-0.6.1
+  - ghci-8.10.2
+  - haskeline-0.8.0.1
+  - hpc-0.6.1.0
+  - integer-gmp-1.0.3.0
+  - libiserv-8.10.2
   - mtl-2.2.2
   - parsec-3.1.14.0
   - pretty-1.1.3.6
-  - process-1.6.8.0
+  - process-1.6.9.0
   - rts-1.0
   - stm-2.5.0.0
-  - template-haskell-2.15.0.0
+  - template-haskell-2.16.0.0
   - terminfo-0.4.1.4
-  - text-1.2.4.0
+  - text-1.2.3.2
   - time-1.9.3
   - transformers-0.5.6.2
   - unix-2.7.2.2
@@ -75,19 +76,17 @@ default-package-overrides:
   # haskell-language-server 0.5.0.0 doesn't accept newer versions
   - fourmolu ==0.2.*
   - refinery ==0.2.*
-  # LTS Haskell 16.20
+  # Stackage Nightly 2020-11-11
   - abstract-deque ==0.3
   - abstract-par ==0.3.3
   - AC-Angle ==1.0
   - accuerr ==0.2.0.2
   - ace ==0.6
   - action-permutations ==0.0.0.1
-  - active ==0.2.0.14
   - ad ==4.4.1
   - adjunctions ==4.4
   - adler32 ==0.1.2.0
-  - advent-of-code-api ==0.2.7.0
-  - aeson ==1.4.7.1
+  - aeson ==1.5.4.1
   - aeson-attoparsec ==0.0.0
   - aeson-better-errors ==0.9.1.0
   - aeson-casing ==0.2.0.0
@@ -101,10 +100,11 @@ default-package-overrides:
   - aeson-picker ==0.1.0.5
   - aeson-pretty ==0.8.8
   - aeson-qq ==0.8.3
-  - aeson-schemas ==1.2.0
-  - aeson-utils ==0.3.0.2
+  - aeson-schemas ==1.3.2
+  - aeson-with ==0.1.2.0
   - aeson-yak ==0.1.1.3
-  - aeson-yaml ==1.0.6.0
+  - aeson-yaml ==1.1.0.0
+  - agda2lagda ==0.2020.11.1
   - al ==0.1.4.2
   - alarmclock ==0.7.0.5
   - alerts ==0.1.2.0
@@ -119,7 +119,6 @@ default-package-overrides:
   - alsa-seq ==0.6.0.7
   - alternative-vector ==0.0.0
   - ALUT ==2.4.0.3
-  - amazonka ==1.6.1
   - amazonka-apigateway ==1.6.1
   - amazonka-application-autoscaling ==1.6.1
   - amazonka-appstream ==1.6.1
@@ -214,35 +213,34 @@ default-package-overrides:
   - annotated-wl-pprint ==0.7.0
   - ansi-terminal ==0.10.3
   - ansi-wl-pprint ==0.6.9
-  - antiope-core ==7.5.3
-  - antiope-dynamodb ==7.5.3
-  - antiope-messages ==7.5.3
-  - antiope-s3 ==7.5.3
-  - antiope-sns ==7.5.3
-  - antiope-sqs ==7.5.3
   - ANum ==0.2.0.2
+  - ap-normalize ==0.1.0.0
   - apecs ==0.9.2
   - apecs-gloss ==0.2.4
   - apecs-physics ==0.4.4
   - api-field-json-th ==0.1.0.2
+  - app-settings ==0.2.0.12
   - appar ==0.1.8
   - appendmap ==0.1.5
+  - apply-refact ==0.8.2.1
   - apportionment ==0.0.0.3
   - approximate ==0.3.2
-  - app-settings ==0.2.0.12
+  - approximate-equality ==1.1.0.2
   - arbor-lru-cache ==0.1.1.1
-  - arithmoi ==0.10.0.0
+  - arbor-postgres ==0.0.5
+  - arithmoi ==0.11.0.1
   - array-memoize ==0.6.0
   - arrow-extras ==0.1.0.1
   - ascii ==1.0.0.2
   - ascii-case ==1.0.0.2
   - ascii-char ==1.0.0.2
-  - asciidiagram ==1.3.3.3
   - ascii-group ==1.0.0.2
   - ascii-predicates ==1.0.0.2
   - ascii-progress ==0.3.3.0
   - ascii-superset ==1.0.0.2
   - ascii-th ==1.0.0.2
+  - asciidiagram ==1.3.3.3
+  - asif ==6.0.4
   - asn1-encoding ==0.9.6
   - asn1-parse ==0.9.5
   - asn1-types ==0.3.4
@@ -251,9 +249,9 @@ default-package-overrides:
   - astro ==0.4.2.1
   - async ==2.2.2
   - async-extra ==0.2.0.0
+  - async-pool ==0.9.1
   - async-refresh ==0.3.0.0
   - async-refresh-tokens ==0.4.0.0
-  - async-timer ==0.2.0.0
   - atom-basic ==0.2.5
   - atomic-primops ==0.8.4
   - atomic-write ==0.2.0.7
@@ -264,54 +262,57 @@ default-package-overrides:
   - attoparsec-iso8601 ==1.0.1.0
   - attoparsec-path ==0.0.0.1
   - audacity ==0.0.2
-  - aur ==7.0.4
-  - aura ==3.1.9
+  - aur ==7.0.5
+  - aura ==3.2.2
   - authenticate ==1.3.5
   - authenticate-oauth ==1.6.0.1
   - auto ==0.4.3.1
-  - autoexporter ==1.1.19
   - auto-update ==0.1.6
+  - autoexporter ==1.1.19
   - avers ==0.0.17.1
   - avro ==0.5.2.0
   - aws-cloudfront-signed-cookies ==0.2.0.6
+  - backtracking ==0.1.0
   - bank-holidays-england ==0.2.0.5
-  - base16 ==0.2.1.0
+  - barbies ==2.0.2.0
+  - base-compat ==0.11.2
+  - base-compat-batteries ==0.11.2
+  - base-orphans ==0.8.3
+  - base-prelude ==1.4
+  - base-unicode-symbols ==0.2.4.2
+  - base16 ==0.3.0.1
   - base16-bytestring ==0.1.1.7
-  - base16-lens ==0.1.2.0
-  - base32 ==0.1.1.2
+  - base16-lens ==0.1.3.0
+  - base32 ==0.2.0.0
   - base32-lens ==0.1.0.0
   - base32string ==0.9.1
+  - base58-bytestring ==0.1.0
   - base58string ==0.10.0
   - base64 ==0.4.2.2
-  - base64-bytestring ==1.0.0.3
+  - base64-bytestring ==1.1.0.0
   - base64-bytestring-type ==1.0.1
   - base64-lens ==0.3.0
   - base64-string ==0.2
-  - base-compat ==0.11.2
-  - base-compat-batteries ==0.11.2
   - basement ==0.0.11
-  - base-noprelude ==4.13.0.0
-  - base-orphans ==0.8.3
-  - base-prelude ==1.3
-  - base-unicode-symbols ==0.2.4.2
   - basic-prelude ==0.7.0
   - bazel-runfiles ==0.12
   - bbdb ==0.8
   - bcrypt ==0.0.11
-  - bech32 ==1.0.2
+  - bech32 ==1.1.0
   - bech32-th ==1.0.2
   - bench ==1.0.12
   - benchpress ==0.2.2.15
   - between ==0.11.0.0
   - bibtex ==0.1.0.6
-  - bifunctors ==5.5.7
+  - bifunctors ==5.5.8
   - bimap ==0.4.0
-  - bimaps ==0.1.0.2
   - bimap-server ==0.1.0.1
+  - bimaps ==0.1.0.2
   - bin ==0.1
   - binary-conduit ==1.3.1
   - binary-ext ==2.0.4
   - binary-ieee754 ==0.1.0.0
+  - binary-instances ==1.0.0.1
   - binary-list ==1.1.1.2
   - binary-orphans ==1.0.1
   - binary-parser ==0.5.6
@@ -319,6 +320,7 @@ default-package-overrides:
   - binary-search ==1.0.0.3
   - binary-shared ==0.8.3
   - binary-tagged ==0.3
+  - binaryen ==0.0.5.0
   - bindings-DSL ==1.0.25
   - bindings-GLFW ==3.3.2.0
   - bindings-libzip ==1.0.1
@@ -326,11 +328,11 @@ default-package-overrides:
   - bins ==0.1.2.0
   - bitarray ==0.0.1.1
   - bits ==0.5.2
-  - bitset-word8 ==0.1.1.2
   - bits-extra ==0.0.2.0
+  - bitset-word8 ==0.1.1.2
   - bitvec ==1.0.3.0
   - blake2 ==0.3.0
-  - blanks ==0.3.0
+  - blanks ==0.5.0
   - blas-carray ==0.1.0.1
   - blas-comfort-array ==0.0.0.2
   - blas-ffi ==0.1
@@ -341,37 +343,38 @@ default-package-overrides:
   - blaze-svg ==0.3.6.1
   - blaze-textual ==0.2.1.0
   - bmp ==1.2.6.3
+  - BNFC ==2.8.4
+  - board-games ==0.3
   - boltzmann-samplers ==0.1.1.0
   - Boolean ==0.2.4
   - boolean-like ==0.1.1.0
-  - boolean-normal-forms ==0.0.1.1
   - boolsimplifier ==0.1.8
   - boots ==0.2.0.1
   - bordacount ==0.1.0.0
   - boring ==0.1.3
   - both ==0.1.1.1
-  - bound ==2.0.1
-  - BoundedChan ==1.0.3.0
+  - bound ==2.0.2
   - bounded-queue ==1.0.0
+  - BoundedChan ==1.0.3.0
   - boundingboxes ==0.2.3
   - bower-json ==1.0.0.1
   - boxes ==0.1.5
-  - brick ==0.52.1
-  - brittany ==0.12.1.1
+  - brick ==0.57
   - broadcast-chan ==0.2.1.1
   - bsb-http-chunked ==0.0.0.4
   - bson ==0.4.0.1
   - btrfs ==0.2.0.0
   - buffer-builder ==0.2.4.7
   - buffer-pipe ==0.0
-  - bugsnag-hs ==0.1.0.3
+  - bugsnag-hs ==0.2.0.3
+  - bugzilla-redhat ==0.3.0
+  - burrito ==1.1.0.2
   - butcher ==1.3.3.2
   - bv ==0.5
   - bv-little ==1.1.1
+  - byte-order ==0.1.2.0
   - byteable ==0.1.1
-  - byte-count-reader ==0.10.1.1
   - bytedump ==1.0
-  - byte-order ==0.1.2.0
   - byteorder ==1.0.4
   - bytes ==0.17
   - byteset ==0.1.1.0
@@ -382,29 +385,33 @@ default-package-overrides:
   - bytestring-strict-builder ==0.4.5.3
   - bytestring-to-vector ==0.3.0.1
   - bytestring-tree-builder ==0.2.7.5
-  - bz2 ==1.0.0.1
+  - bz2 ==1.0.1.0
+  - bzlib ==0.5.1.0
   - bzlib-conduit ==0.3.0.2
+  - c14n ==0.1.0.1
   - c2hs ==0.28.6
-  - cabal-appimage ==0.3.0.0
-  - cabal-debian ==5.0.3
+  - ca-province-codes ==1.0.0.0
+  - cabal-debian ==5.1
   - cabal-doctest ==1.0.8
+  - cabal-file ==0.1.0
+  - cabal-flatpak ==0.1.0.2
+  - cabal-plan ==0.7.2.0
   - cabal-rpm ==2.0.7
   - cache ==0.1.3.0
   - cacophony ==0.10.1
   - calendar-recycling ==0.0.0.1
   - call-stack ==0.2.0
   - can-i-haz ==0.3.1.0
-  - ca-province-codes ==1.0.0.0
   - cardano-coin-selection ==1.0.1
   - carray ==0.1.6.8
   - casa-client ==0.0.1
   - casa-types ==0.0.1
-  - cased ==0.1.0.0
   - case-insensitive ==1.2.1.0
+  - cased ==0.1.0.0
   - cases ==0.1.4
   - casing ==0.1.4.1
   - cassava ==0.5.2.0
-  - cassava-conduit ==0.5.1
+  - cassava-conduit ==0.6.0
   - cassava-megaparsec ==2.0.2
   - cast ==0.1.0.2
   - category ==0.2.5.0
@@ -416,13 +423,13 @@ default-package-overrides:
   - cereal-text ==0.1.0.2
   - cereal-vector ==0.2.0.1
   - cfenv ==0.1.0.0
+  - cgi ==3001.5.0.0
   - chan ==0.0.4.1
   - ChannelT ==0.0.0.7
-  - character-cases ==0.1.0.4
+  - character-cases ==0.1.0.6
   - charset ==0.3.7.1
   - charsetdetect-ae ==1.1.0.4
   - Chart ==1.9.3
-  - Chart-diagrams ==1.9.3
   - chaselev-deque ==0.5.0.5
   - ChasingBottoms ==1.3.1.9
   - cheapskate ==0.1.1.2
@@ -442,12 +449,11 @@ default-package-overrides:
   - cipher-des ==0.0.6
   - cipher-rc4 ==0.1.4
   - circle-packing ==0.1.0.6
-  - clash-ghc ==1.2.4
-  - clash-lib ==1.2.4
-  - clash-prelude ==1.2.4
+  - clash-ghc ==1.2.5
+  - clash-lib ==1.2.5
+  - clash-prelude ==1.2.5
   - classy-prelude ==1.5.0
   - classy-prelude-conduit ==1.5.0
-  - classy-prelude-yesod ==1.5.0
   - clay ==0.13.3
   - clientsession ==0.9.1.2
   - climb ==0.3.3
@@ -460,15 +466,13 @@ default-package-overrides:
   - cmark-gfm ==0.2.2
   - cmark-lucid ==0.1.0.0
   - cmdargs ==0.10.20
-  - codec-beam ==0.2.0
-  - codec-rpm ==0.2.2
-  - code-page ==0.2
-  - coercible-utils ==0.1.0
   - co-log ==0.4.0.1
   - co-log-concurrent ==0.5.0.0
   - co-log-core ==0.2.1.1
-  - co-log-polysemy ==0.0.1.2
-  - Color ==0.1.4
+  - code-page ==0.2
+  - codec-beam ==0.2.0
+  - codec-rpm ==0.2.2
+  - Color ==0.3.0
   - colorful-monoids ==0.2.1.3
   - colorize-haskell ==1.0.1
   - colour ==2.3.5
@@ -478,11 +482,21 @@ default-package-overrides:
   - comfort-graph ==0.0.3.1
   - commutative ==0.0.2
   - comonad ==5.0.6
+  - comonad-extras ==4.0.1
   - compactmap ==0.1.4.2.1
   - compensated ==0.8.1
   - compiler-warnings ==0.1.0
   - composable-associations ==0.1.0.0
   - composable-associations-aeson ==0.1.0.0
+  - composite-aeson ==0.7.4.0
+  - composite-aeson-path ==0.7.4.0
+  - composite-aeson-refined ==0.7.4.0
+  - composite-base ==0.7.4.0
+  - composite-binary ==0.7.4.0
+  - composite-ekg ==0.7.4.0
+  - composite-hashable ==0.7.4.0
+  - composite-tuple ==0.1.2.0
+  - composite-xstep ==0.1.0.0
   - composition ==1.0.2.1
   - composition-extra ==2.0.0
   - concise ==0.1.0.1
@@ -503,17 +517,18 @@ default-package-overrides:
   - conferer-hspec ==0.4.0.1
   - conferer-source-json ==0.4.0.1
   - conferer-warp ==0.4.0.1
-  - ConfigFile ==1.1.4
   - config-ini ==0.2.4.0
+  - ConfigFile ==1.1.4
   - configurator ==0.3.0.0
   - configurator-export ==0.1.0.1
-  - configurator-pg ==0.2.4
+  - configurator-pg ==0.2.5
   - connection ==0.3.1
   - connection-pool ==0.2.2
   - console-style ==0.0.2.1
   - constraint ==0.1.4.0
-  - constraints ==0.12
   - constraint-tuples ==0.1.2
+  - constraints ==0.12
+  - construct ==0.3
   - contravariant ==1.5.2
   - contravariant-extras ==0.3.5.2
   - control-bool ==0.2.1
@@ -521,16 +536,17 @@ default-package-overrides:
   - control-monad-omega ==0.3.2
   - convertible ==1.1.1.0
   - cookie ==0.4.5
-  - core-data ==0.2.1.8
-  - core-program ==0.2.5.0
-  - core-text ==0.2.3.6
+  - core-data ==0.2.1.9
+  - core-program ==0.2.6.0
+  - core-text ==0.3.0.0
   - countable ==1.0
+  - country ==0.2.1
   - cpio-conduit ==0.7.0
   - cpphs ==1.20.9.1
   - cprng-aes ==0.6.1
   - cpu ==0.1.2
   - cpuinfo ==0.1.0.1
-  - crackNum ==2.3
+  - crackNum ==2.4
   - crc32c ==0.0.0
   - credential-store ==0.1.2
   - criterion ==1.5.7.0
@@ -538,28 +554,25 @@ default-package-overrides:
   - cron ==0.7.0
   - crypto-api ==0.13.3
   - crypto-cipher-types ==0.0.9
-  - cryptocompare ==0.1.2
   - crypto-enigma ==0.1.1.6
+  - crypto-numbers ==0.2.7
+  - crypto-pubkey ==0.2.8
+  - crypto-pubkey-types ==0.4.3
+  - crypto-random ==0.0.9
+  - crypto-random-api ==0.2.0
+  - cryptocompare ==0.1.2
   - cryptohash ==0.11.9
   - cryptohash-cryptoapi ==0.1.4
   - cryptohash-md5 ==0.11.100.1
   - cryptohash-sha1 ==0.11.100.1
   - cryptohash-sha256 ==0.11.101.0
-  - cryptohash-sha512 ==0.11.100.1
-  - cryptonite ==0.26
+  - cryptonite ==0.27
   - cryptonite-conduit ==0.2.2
   - cryptonite-openssl ==0.7
-  - crypto-numbers ==0.2.7
-  - crypto-pubkey ==0.2.8
-  - crypto-pubkey-types ==0.4.3
-  - crypto-random ==0.0.9
-  - crypto-random-api ==0.2.0
-  - crypt-sha512 ==0
   - csp ==1.4.0
   - css-syntax ==0.1.0.0
   - css-text ==0.1.3.0
   - csv ==0.1.2
-  - csv-conduit ==0.7.1.0
   - ctrie ==0.2
   - cubicbezier ==0.6.0.6
   - cubicspline ==0.1.2
@@ -578,6 +591,7 @@ default-package-overrides:
   - d10 ==0.2.1.6
   - data-accessor ==0.2.3
   - data-accessor-mtl ==0.2.0.4
+  - data-accessor-template ==0.2.1.16
   - data-accessor-transformers ==0.2.1.7
   - data-ascii ==1.0.0.2
   - data-binary-ieee754 ==0.4.4
@@ -591,12 +605,12 @@ default-package-overrides:
   - data-default-instances-dlist ==0.0.1
   - data-default-instances-old-locale ==0.0.1
   - data-diverse ==4.7.0.0
-  - datadog ==0.2.5.0
   - data-dword ==0.3.2
   - data-endian ==0.1.1
-  - data-fix ==0.2.1
+  - data-fix ==0.3.0
   - data-forest ==0.1.0.8
   - data-has ==0.3.0.0
+  - data-hash ==0.2.0.1
   - data-interval ==2.0.1
   - data-inttrie ==0.1.4
   - data-lens-light ==0.1.2.2
@@ -609,7 +623,7 @@ default-package-overrides:
   - data-reify ==0.6.3
   - data-serializer ==0.3.4.1
   - data-textual ==0.3.0.3
-  - data-tree-print ==0.1.0.2
+  - datadog ==0.2.5.0
   - dataurl ==0.1.0.0
   - DAV ==1.3.4
   - DBFunctor ==0.1.1.1
@@ -624,37 +638,32 @@ default-package-overrides:
   - deepseq-generics ==0.2.0.0
   - deepseq-instances ==0.1.0.1
   - deferred-folds ==0.9.11
-  - dejafu ==2.3.0.1
+  - dejafu ==2.4.0.0
   - dense-linear-algebra ==0.1.0.0
   - depq ==0.4.1.0
   - deque ==0.4.3
+  - derive-topdown ==0.0.2.2
   - deriveJsonNoPrefix ==0.1.0.1
   - deriving-aeson ==0.2.6
-  - deriving-compat ==0.5.9
+  - deriving-compat ==0.5.10
   - derulo ==1.0.9
-  - detour-via-sci ==1.0.0
-  - dhall ==1.32.0
-  - dhall-bash ==1.0.30
-  - dhall-json ==1.6.4
-  - dhall-lsp-server ==1.0.8
-  - dhall-yaml ==1.1.0
-  - diagrams ==1.4
-  - diagrams-contrib ==1.4.4
-  - diagrams-core ==1.4.2
-  - diagrams-lib ==1.4.3
-  - diagrams-postscript ==1.5
-  - diagrams-rasterific ==1.4.2
+  - dhall ==1.36.0
+  - dhall-bash ==1.0.34
+  - dhall-json ==1.7.3
+  - dhall-lsp-server ==1.0.11
+  - dhall-yaml ==1.2.3
+  - di-core ==1.0.4
+  - di-monad ==1.3.1
   - diagrams-solve ==0.1.2
-  - diagrams-svg ==1.4.3
   - dialogflow-fulfillment ==0.1.1.3
-  - di-core ==1.0.4
   - dictionary-sharing ==0.1.0.0
   - Diff ==0.4.0
   - digest ==0.0.1.2
   - digits ==0.3.1
   - dimensional ==1.3
-  - di-monad ==1.3.1
+  - direct-sqlite ==2.3.26
   - directory-tree ==0.12.1
+  - dirichlet ==0.1.0.0
   - discount ==0.1.1
   - disk-free-space ==0.1.0.1
   - distributed-closure ==0.4.2.0
@@ -665,15 +674,16 @@ default-package-overrides:
   - dlist-instances ==0.1.1.1
   - dlist-nonempty ==0.1.1
   - dns ==4.0.1
+  - do-list ==1.0.1
+  - do-notation ==0.1.0.2
   - dockerfile ==0.2.0
   - doclayout ==0.3
   - doctemplates ==0.8.2
   - doctest ==0.16.3
   - doctest-discover ==0.2.0.0
-  - doctest-driver-gen ==0.3.0.2
+  - doctest-exitcode-stdio ==0.0
+  - doctest-lib ==0.1
   - doldol ==0.4.1.2
-  - do-list ==1.0.1
-  - do-notation ==0.1.0.2
   - dotenv ==0.8.0.7
   - dotgen ==0.4.3
   - dotnet-timespan ==0.0.1.0
@@ -682,7 +692,6 @@ default-package-overrides:
   - drinkery ==0.4
   - dsp ==0.2.5.1
   - dual ==0.1.1.1
-  - dual-tree ==0.2.2.1
   - dublincore-xml-conduit ==0.1.0.2
   - dunai ==0.7.0
   - duration ==0.1.0.0
@@ -700,9 +709,9 @@ default-package-overrides:
   - edit-distance ==0.2.2.1
   - edit-distance-vector ==1.0.0.4
   - editor-open ==0.6.0.0
-  - egison ==4.0.3
-  - egison-pattern-src ==0.2.1.0
-  - egison-pattern-src-th-mode ==0.2.1.1
+  - egison ==4.1.2
+  - egison-pattern-src ==0.2.1.2
+  - egison-pattern-src-th-mode ==0.2.1.2
   - either ==5.0.1.1
   - either-both ==0.1.1.1
   - either-unwrap ==1.1
@@ -712,53 +721,61 @@ default-package-overrides:
   - ekg-statsd ==0.2.5.0
   - elerea ==2.9.0
   - elf ==0.30
-  - eliminators ==0.6
-  - elm2nix ==0.2
+  - eliminators ==0.7
   - elm-bridge ==0.6.1
   - elm-core-sources ==1.0.0
   - elm-export ==0.6.0.1
-  - emacs-module ==0.1.1
+  - elm2nix ==0.2
+  - elynx ==0.5.0
+  - elynx-markov ==0.5.0
+  - elynx-nexus ==0.5.0
+  - elynx-seq ==0.5.0
+  - elynx-tools ==0.5.0
+  - elynx-tree ==0.5.0
   - email-validate ==2.3.2.13
   - emojis ==0.1
   - enclosed-exceptions ==1.0.3
   - ENIG ==0.0.1.0
   - entropy ==0.4.1.6
+  - enum-subset-generate ==0.1.0.0
   - enummapset ==0.6.0.3
   - enumset ==0.0.5
-  - enum-subset-generate ==0.1.0.0
   - envelope ==0.2.2.0
   - envy ==2.1.0.0
   - epub-metadata ==4.5
   - eq ==4.2.1
   - equal-files ==0.0.5.3
   - equational-reasoning ==0.6.0.3
+  - equivalence ==0.3.5
   - erf ==2.0.0.0
   - errors ==2.3.0
   - errors-ext ==0.4.2
   - ersatz ==0.4.8
-  - esqueleto ==3.3.4.0
-  - essence-of-live-coding ==0.1.0.3
-  - essence-of-live-coding-gloss ==0.1.0.3
-  - essence-of-live-coding-pulse ==0.1.0.3
-  - essence-of-live-coding-quickcheck ==0.1.0.3
+  - esqueleto ==3.4.0.1
+  - essence-of-live-coding ==0.2.4
+  - essence-of-live-coding-gloss ==0.2.4
+  - essence-of-live-coding-pulse ==0.2.4
+  - essence-of-live-coding-quickcheck ==0.2.4
   - etc ==0.4.1.0
+  - eve ==0.1.9.0
+  - event-list ==0.1.2
   - eventful-core ==0.2.0
   - eventful-test-helpers ==0.2.0
-  - event-list ==0.1.2
   - eventstore ==1.4.1
   - every ==0.0.1
   - exact-combinatorics ==0.2.0.9
   - exact-pi ==0.5.0.1
   - exception-hierarchy ==0.1.0.4
   - exception-mtl ==0.4.0.1
-  - exceptions ==0.10.4
   - exception-transformers ==0.4.0.9
+  - exception-via ==0.1.0.0
+  - exceptions ==0.10.4
   - executable-path ==0.0.3.1
   - exit-codes ==1.0.0
   - exomizer ==1.0.0
+  - exp-pairs ==0.2.1.0
   - expiring-cache-map ==0.0.6.1
   - explicit-exception ==0.1.10
-  - exp-pairs ==0.2.0.0
   - express ==0.1.3
   - extended-reals ==0.2.4.0
   - extensible-effects ==5.0.0.1
@@ -768,8 +785,8 @@ default-package-overrides:
   - extrapolate ==0.4.2
   - fail ==4.9.0.0
   - failable ==1.2.4.0
-  - fakedata ==0.6.1
-  - farmhash ==0.1.0.5
+  - fakedata ==0.8.0
+  - fakedata-parser ==0.1.0.0
   - fast-digits ==0.3.0.0
   - fast-logger ==3.0.2
   - fast-math ==1.0.2
@@ -781,13 +798,12 @@ default-package-overrides:
   - FenwickTree ==0.1.2.1
   - fft ==0.1.8.6
   - fgl ==5.7.0.3
-  - filecache ==0.4.1
-  - file-embed ==0.0.11.2
+  - file-embed ==0.0.13.0
   - file-embed-lzma ==0
-  - filelock ==0.1.1.5
-  - filemanip ==0.3.6.3
   - file-modules ==0.1.2.4
   - file-path-th ==0.1.0.0
+  - filelock ==0.1.1.5
+  - filemanip ==0.3.6.3
   - filepattern ==0.1.2
   - fileplow ==0.1.0.0
   - filtrable ==0.1.4.0
@@ -807,7 +823,8 @@ default-package-overrides:
   - flags-applicative ==0.1.0.2
   - flat ==0.4.4
   - flat-mcmc ==1.5.2
-  - FloatingHex ==0.4
+  - flexible-defaults ==0.0.3
+  - FloatingHex ==0.5
   - floatshow ==0.2.4
   - flow ==1.0.21
   - flush-queue ==1.0.0
@@ -816,14 +833,12 @@ default-package-overrides:
   - fn ==0.3.0.2
   - focus ==1.0.1.4
   - focuslist ==0.1.0.2
-  - foldable1 ==0.1.0.0
   - fold-debounce ==0.2.0.9
-  - fold-debounce-conduit ==0.2.0.5
-  - foldl ==1.4.6
+  - foldable1 ==0.1.0.0
+  - foldl ==1.4.10
   - folds ==0.7.5
   - follow-file ==0.0.3
   - FontyFruity ==0.5.3.5
-  - force-layout ==0.4.0.6
   - foreign-store ==0.2
   - ForestStructures ==0.0.1.0
   - forkable-monad ==0.2.0.3
@@ -831,12 +846,12 @@ default-package-overrides:
   - format-numbers ==0.1.0.1
   - formatting ==6.3.7
   - foundation ==0.0.25
-  - free ==5.1.3
+  - free ==5.1.4
   - free-categories ==0.2.0.2
+  - free-vl ==0.1.4
   - freenect ==1.2.1
   - freer-simple ==1.2.1.1
   - freetype2 ==0.2.0
-  - free-vl ==0.1.4
   - friendly-time ==0.4.1
   - from-sum ==0.2.3.0
   - frontmatter ==0.1.0.2
@@ -847,34 +862,35 @@ default-package-overrides:
   - funcmp ==1.9
   - function-builder ==0.3.0.1
   - functor-classes-compat ==1
-  - fused-effects ==1.0.2.2
   - fusion-plugin ==0.2.1
   - fusion-plugin-types ==0.1.0
   - fuzzcheck ==0.1.1
   - fuzzy ==0.1.0.0
   - fuzzy-dates ==0.1.1.2
-  - fuzzyset ==0.2.0
   - fuzzy-time ==0.1.0.0
+  - fuzzyset ==0.2.0
   - gauge ==0.2.5
   - gd ==3000.7.3
   - gdp ==0.0.3.0
   - general-games ==1.1.1
   - generic-arbitrary ==0.1.0
   - generic-constraints ==1.1.1.1
-  - generic-data ==0.8.3.0
+  - generic-data ==0.9.2.0
+  - generic-data-surgery ==0.3.0.0
   - generic-deriving ==1.13.1
   - generic-lens ==2.0.0.0
   - generic-lens-core ==2.0.0.0
   - generic-monoid ==0.1.0.1
   - generic-optics ==2.0.0.0
-  - GenericPretty ==1.2.2
   - generic-random ==1.3.0.1
+  - GenericPretty ==1.2.2
   - generics-sop ==0.5.1.0
   - generics-sop-lens ==0.2.0.1
+  - geniplate-mirror ==0.7.7
   - genvalidity ==0.11.0.0
   - genvalidity-aeson ==0.3.0.0
   - genvalidity-bytestring ==0.6.0.0
-  - genvalidity-containers ==0.8.0.2
+  - genvalidity-containers ==0.9.0.0
   - genvalidity-criterion ==0.2.0.0
   - genvalidity-hspec ==0.7.0.4
   - genvalidity-hspec-aeson ==0.3.1.1
@@ -897,14 +913,10 @@ default-package-overrides:
   - geojson ==4.0.2
   - getopt-generics ==0.13.0.4
   - ghc-byteorder ==4.11.0.0.10
-  - ghc-check ==0.5.0.1
-  - ghc-compact ==0.1.0.0
+  - ghc-check ==0.5.0.2
   - ghc-core ==0.5.6
   - ghc-events ==0.13.0
-  - ghc-exactprint ==0.6.2
-  - ghcid ==0.8.7
-  - ghci-hexcalc ==0.1.1.0
-  - ghcjs-codemirror ==0.0.0.2
+  - ghc-exactprint ==0.6.3.2
   - ghc-lib ==8.10.2.20200916
   - ghc-lib-parser ==8.10.2.20200916
   - ghc-lib-parser-ex ==8.10.0.16
@@ -914,41 +926,47 @@ default-package-overrides:
   - ghc-source-gen ==0.4.0.0
   - ghc-syntax-highlighter ==0.0.6.0
   - ghc-tcplugins-extra ==0.4
-  - ghc-typelits-extra ==0.4
+  - ghc-trace-events ==0.1.2.1
+  - ghc-typelits-extra ==0.4.1
   - ghc-typelits-knownnat ==0.7.3
   - ghc-typelits-natnormalise ==0.7.2
   - ghc-typelits-presburger ==0.3.0.1
+  - ghci-hexcalc ==0.1.1.0
+  - ghcid ==0.8.7
+  - ghcjs-codemirror ==0.0.0.2
   - ghost-buster ==0.1.1.0
-  - gi-atk ==2.0.21
-  - gi-cairo ==1.0.23
-  - gi-cairo-connector ==0.0.1
-  - gi-cairo-render ==0.0.1
-  - gi-dbusmenu ==0.4.7
-  - gi-dbusmenugtk3 ==0.4.8
-  - gi-gdk ==3.0.22
-  - gi-gdkpixbuf ==2.0.23
-  - gi-gdkx11 ==3.0.9
-  - gi-gio ==2.0.26
-  - gi-glib ==2.0.23
-  - gi-gobject ==2.0.22
-  - gi-graphene ==1.0.1
-  - gi-gtk ==3.0.33
-  - gi-gtk-hs ==0.3.8.1
+  - gi-atk ==2.0.22
+  - gi-cairo ==1.0.24
+  - gi-cairo-connector ==0.1.0
+  - gi-cairo-render ==0.1.0
+  - gi-dbusmenu ==0.4.8
+  - gi-dbusmenugtk3 ==0.4.9
+  - gi-gdk ==3.0.23
+  - gi-gdkpixbuf ==2.0.24
+  - gi-gdkx11 ==3.0.10
+  - gi-gio ==2.0.27
+  - gi-glib ==2.0.24
+  - gi-gobject ==2.0.24
+  - gi-graphene ==1.0.2
+  - gi-gtk ==3.0.36
+  - gi-gtk-hs ==0.3.9
+  - gi-harfbuzz ==0.0.3
+  - gi-pango ==1.0.23
+  - gi-xlib ==2.0.9
   - ginger ==0.10.1.0
   - gingersnap ==0.3.1.0
-  - gi-pango ==1.0.22
-  - giphy-api ==0.7.0.0
-  - githash ==0.1.4.0
+  - githash ==0.1.5.0
+  - github-release ==1.3.3
   - github-rest ==1.0.3
   - github-types ==0.2.1
-  - gitlab-haskell ==0.1.8
+  - github-webhooks ==0.15.0
+  - gitlab-haskell ==0.2.3
   - gitrev ==1.3.1
-  - gi-xlib ==2.0.8
   - gl ==0.9
   - glabrous ==2.0.2
   - GLFW-b ==3.3.0.0
   - Glob ==0.10.1
-  - gloss ==1.13.1.2
+  - gloss ==1.13.2.1
   - gloss-rendering ==1.13.1.1
   - GLURaw ==2.0.0.4
   - GLUT ==2.7.0.15
@@ -958,60 +976,54 @@ default-package-overrides:
   - gothic ==0.1.5
   - gpolyline ==0.1.0.1
   - graph-core ==0.3.0.0
+  - graph-wrapper ==0.2.6.0
   - graphite ==0.10.0.1
+  - graphql-client ==1.1.0
   - graphs ==0.7.1
   - graphviz ==2999.20.1.0
-  - graph-wrapper ==0.2.6.0
   - gravatar ==0.8.0
-  - greskell ==1.1.0.3
-  - greskell-core ==0.1.3.5
-  - greskell-websocket ==0.1.2.4
   - groom ==0.1.2.1
   - group-by-date ==0.1.0.3
-  - groups ==0.4.1.0
+  - groups ==0.5
   - gtk-sni-tray ==0.1.6.0
   - gtk-strut ==0.1.3.0
   - guarded-allocation ==0.0.1
   - hackage-db ==2.1.0
   - hackage-security ==0.6.0.1
-  - haddock-library ==1.8.0
-  - hadolint ==1.18.2
+  - haddock-library ==1.9.0
   - hadoop-streaming ==0.2.0.3
-  - hakyll ==4.13.4.0
   - half ==0.3
   - hall-symbols ==0.1.0.6
   - hamtsolo ==1.0.3
   - HandsomeSoup ==0.4.2
   - hapistrano ==0.4.1.2
-  - happstack-server ==7.6.1
-  - happy ==1.19.12
+  - happstack-server ==7.7.0
+  - happy ==1.20.0
   - HasBigDecimal ==0.1.1
-  - hasbolt ==0.1.4.3
   - hashable ==1.3.0.0
   - hashable-time ==0.2.0.2
   - hashids ==1.0.2.4
+  - hashing ==0.1.0.1
   - hashmap ==1.3.3
   - hashtables ==1.2.4.1
-  - haskeline ==0.7.5.0
-  - haskell-gi ==0.23.1
-  - haskell-gi-base ==0.23.0
+  - haskeline ==0.8.1.0
+  - haskell-gi ==0.24.5
+  - haskell-gi-base ==0.24.4
   - haskell-gi-overloading ==1.0
-  - haskell-igraph ==0.8.0
   - haskell-import-graph ==1.0.4
   - haskell-lexer ==1.1
   - haskell-lsp ==0.22.0.0
   - haskell-lsp-types ==0.22.0.0
   - haskell-names ==0.9.9
-  - haskell-src ==1.0.3.1
   - haskell-src-exts ==1.23.1
   - haskell-src-exts-util ==0.2.5
   - haskell-src-meta ==0.8.5
   - haskey-btree ==0.3.0.1
-  - haskoin-core ==0.13.4
-  - haskoin-node ==0.13.0
-  - hasql ==1.4.3
+  - hasql ==1.4.4.2
+  - hasql-notifications ==0.1.0.0
   - hasql-optparse-applicative ==0.3.0.6
   - hasql-pool ==0.5.2
+  - hasql-queue ==1.2.0.2
   - hasql-transaction ==1.0.0.1
   - hasty-hamiltonian ==1.3.3
   - HaTeX ==3.22.3.0
@@ -1021,11 +1033,12 @@ default-package-overrides:
   - hdaemonize ==0.5.6
   - HDBC ==2.4.0.3
   - HDBC-session ==0.1.2.0
-  - headroom ==0.2.2.1
+  - headroom ==0.3.1.0
   - heap ==1.0.4
   - heaps ==0.3.6.1
   - hebrew-time ==0.1.2
   - hedgehog ==1.0.3
+  - hedgehog-classes ==0.2.5.1
   - hedgehog-corpus ==0.2.0
   - hedgehog-fakedata ==0.0.1.3
   - hedgehog-fn ==1.0
@@ -1040,31 +1053,37 @@ default-package-overrides:
   - hexstring ==0.11.1
   - hformat ==0.3.3.1
   - hfsevents ==0.1.6
-  - hidapi ==0.1.5
-  - hie-bios ==0.5.1
+  - hgeometry ==0.11.0.0
+  - hgeometry-combinatorial ==0.11.0.0
+  - hgrev ==0.2.6
   - hi-file-parser ==0.1.0.0
-  - higher-leveldb ==0.5.0.2
+  - hidapi ==0.1.5
+  - hie-bios ==0.7.1
+  - higher-leveldb ==0.6.0.0
   - highlighting-kate ==0.6.4
   - hinfo ==0.0.3.0
-  - hinotify ==0.4
+  - hinotify ==0.4.1
   - hint ==0.9.0.3
   - hjsmin ==0.2.0.4
   - hkd-default ==1.1.0.0
   - hkgr ==0.2.6.1
   - hlibcpuid ==0.2.0
   - hlibgit2 ==0.18.0.16
+  - hlibsass ==0.1.10.1
   - hmatrix ==0.20.0.0
   - hmatrix-gsl ==0.19.0.1
   - hmatrix-gsl-stats ==0.4.1.8
   - hmatrix-morpheus ==0.1.1.2
   - hmatrix-vector-sized ==0.1.3.0
+  - hmm-lapack ==0.4
   - hmpfr ==0.4.4
+  - hnix-store-core ==0.2.0.0
   - hnock ==0.4.0
-  - hoauth2 ==1.14.0
-  - hOpenPGP ==2.9.4
-  - hopenpgp-tools ==0.23.1
+  - hoauth2 ==1.16.0
+  - hOpenPGP ==2.9.5
+  - hopenpgp-tools ==0.23.3
   - hopfli ==0.2.2.1
-  - hosc ==0.17
+  - hosc ==0.18.1
   - hostname ==1.0
   - hostname-validate ==1.0.0
   - hourglass ==0.2.12
@@ -1074,28 +1093,29 @@ default-package-overrides:
   - hpack-dhall ==0.5.2
   - hpc-codecov ==0.2.0.0
   - hpc-lcov ==1.0.1
-  - hreader ==1.1.0
-  - hreader-lens ==0.1.3.0
+  - hprotoc ==2.4.17
   - hruby ==0.3.8
   - hs-bibutils ==6.10.0.0
+  - hs-functors ==0.1.7.1
+  - hs-GeoIP ==0.3
+  - hs-php-session ==0.0.9.3
+  - hsass ==0.8.0
   - hsc2hs ==0.68.7
   - hscolour ==1.24.4
   - hsdns ==1.8
   - hsebaysdk ==0.4.1.0
-  - hsemail ==2.2.0
-  - hset ==2.2.0
-  - hs-functors ==0.1.7.1
-  - hs-GeoIP ==0.3
+  - hsemail ==2.2.1
   - hsini ==0.5.1.2
   - hsinstall ==2.6
   - HSlippyMap ==3.0.1
   - hslogger ==1.3.1.0
-  - hslua ==1.0.3.2
+  - hslua ==1.2.0
   - hslua-aeson ==1.0.3.1
-  - hslua-module-doclayout ==0.1.0
+  - hslua-module-doclayout ==0.2.0.1
   - hslua-module-system ==0.2.2.1
-  - hslua-module-text ==0.2.1
-  - HsOpenSSL ==0.11.4.20
+  - hslua-module-text ==0.3.0.1
+  - HsOpenSSL ==0.11.5.1
+  - HsOpenSSL-x509-system ==0.1.0.4
   - hsp ==0.10.0
   - hspec ==2.7.4
   - hspec-attoparsec ==0.1.0.2
@@ -1110,15 +1130,13 @@ default-package-overrides:
   - hspec-golden-aeson ==0.7.0.0
   - hspec-hedgehog ==0.0.1.2
   - hspec-leancheck ==0.0.4
-  - hspec-megaparsec ==2.1.0
+  - hspec-megaparsec ==2.2.0
   - hspec-meta ==2.6.0
-  - hspec-need-env ==0.1.0.5
   - hspec-parsec ==0
   - hspec-smallcheck ==0.5.2
   - hspec-tables ==0.0.1
   - hspec-wai ==0.10.1
   - hspec-wai-json ==0.10.1
-  - hs-php-session ==0.0.9.3
   - hsshellscript ==3.4.5
   - HStringTemplate ==0.8.7
   - HSvm ==0.1.1.3.22
@@ -1126,17 +1144,15 @@ default-package-overrides:
   - HsYAML-aeson ==0.2.0.0
   - hsyslog ==5.0.2
   - htaglib ==1.2.0
-  - HTF ==0.14.0.3
   - html ==1.0.1.2
   - html-conduit ==1.3.2.1
   - html-entities ==1.1.4.3
   - html-entity-map ==0.1.0.0
   - htoml ==1.0.0.3
-  - http2 ==2.0.5
   - HTTP ==4000.3.15
   - http-api-data ==0.4.1.1
   - http-client ==0.6.4.1
-  - http-client-openssl ==0.3.1.0
+  - http-client-openssl ==0.3.2.0
   - http-client-overrides ==0.1.1.0
   - http-client-tls ==0.3.5.3
   - http-common ==0.8.2.1
@@ -1144,37 +1160,51 @@ default-package-overrides:
   - http-date ==0.0.10
   - http-directory ==0.1.8
   - http-download ==0.2.0.0
-  - httpd-shed ==0.4.1.1
   - http-link-header ==1.0.3.1
   - http-media ==0.8.0.0
+  - http-query ==0.1.0
   - http-reverse-proxy ==0.6.0
   - http-streams ==0.8.7.2
   - http-types ==0.12.3
+  - http2 ==2.0.5
+  - httpd-shed ==0.4.1.1
   - human-readable-duration ==0.2.1.4
-  - HUnit ==1.6.0.0
+  - HUnit ==1.6.1.0
   - HUnit-approx ==1.1.1.1
   - hunit-dejafu ==2.0.0.4
   - hvect ==0.4.0.0
-  - hvega ==0.9.1.0
+  - hvega ==0.11.0.0
   - hw-balancedparens ==0.4.1.1
   - hw-bits ==0.7.2.1
   - hw-conduit ==0.2.1.0
   - hw-conduit-merges ==0.2.1.0
   - hw-diagnostics ==0.0.1.0
-  - hweblib ==0.6.3
+  - hw-dsv ==0.4.1.0
+  - hw-eliasfano ==0.1.2.0
   - hw-excess ==0.2.3.0
   - hw-fingertree ==0.1.2.0
   - hw-fingertree-strict ==0.1.2.0
   - hw-hedgehog ==0.1.1.0
   - hw-hspec-hedgehog ==0.1.1.0
   - hw-int ==0.0.2.0
+  - hw-ip ==2.4.2.0
+  - hw-json ==1.3.2.2
   - hw-json-simd ==0.1.1.0
+  - hw-json-simple-cursor ==0.1.1.0
+  - hw-json-standard-cursor ==0.2.3.1
+  - hw-kafka-client ==3.1.2
   - hw-mquery ==0.2.1.0
+  - hw-packed-vector ==0.2.1.0
   - hw-parser ==0.1.1.0
   - hw-prim ==0.6.3.0
+  - hw-rankselect ==0.13.4.0
   - hw-rankselect-base ==0.3.4.1
+  - hw-simd ==0.1.2.0
   - hw-streams ==0.0.1.0
   - hw-string-parse ==0.0.0.4
+  - hw-succinct ==0.1.0.1
+  - hw-xml ==0.5.1.0
+  - hweblib ==0.6.3
   - hxt ==9.3.1.18
   - hxt-charproperties ==9.4.0.0
   - hxt-css ==0.1.0.3
@@ -1185,9 +1215,9 @@ default-package-overrides:
   - hxt-tagsoup ==9.1.4
   - hxt-unicode ==9.0.2.4
   - hybrid-vectors ==0.2.2
+  - hyper ==0.1.0.3
   - hyperloglog ==0.4.3
   - hyphenation ==0.8
-  - hyraxAbif ==0.2.3.21
   - iconv ==0.4.1.3
   - identicon ==0.2.2
   - ieee754 ==0.8.0
@@ -1201,7 +1231,7 @@ default-package-overrides:
   - immortal ==0.3
   - immortal-queue ==0.1.0.1
   - include-file ==0.1.0.4
-  - incremental-parser ==0.4.0.2
+  - incremental-parser ==0.5
   - indents ==0.5.0.1
   - indexed ==0.1.3
   - indexed-containers ==0.1.0.2
@@ -1209,29 +1239,29 @@ default-package-overrides:
   - indexed-profunctors ==0.1
   - infer-license ==0.2.0
   - inflections ==0.4.0.6
-  - influxdb ==1.7.1.6
+  - influxdb ==1.9.0
   - ini ==0.4.1
   - inj ==1.0
   - inline-c ==0.9.1.3
   - inline-c-cpp ==0.4.0.2
   - inliterate ==0.1.0
+  - input-parsers ==0.1.0.1
   - insert-ordered-containers ==0.2.3.1
   - inspection-testing ==0.4.2.4
   - instance-control ==0.1.2.0
-  - int-cast ==0.2.0.0
-  - integer-logarithms ==1.0.3
+  - integer-logarithms ==1.0.3.1
   - integer-roots ==1.0
   - integration ==0.2.1
   - intern ==0.9.3
   - interpolate ==0.2.1
   - interpolatedstring-perl6 ==1.0.2
   - interpolation ==0.1.1.1
-  - interpolator ==1.0.0
+  - interpolator ==1.1.0.2
   - IntervalMap ==0.6.1.2
   - intervals ==0.9.1
-  - intro ==0.7.0.0
+  - intro ==0.9.0.0
   - intset-imperative ==0.1.0.0
-  - invariant ==0.5.3
+  - invariant ==0.5.4
   - invertible ==0.2.0.7
   - invertible-grammar ==0.1.3
   - io-machine ==0.2.0.0
@@ -1250,27 +1280,29 @@ default-package-overrides:
   - irc-client ==1.1.2.0
   - irc-conduit ==0.3.0.4
   - irc-ctcp ==0.1.3.0
-  - isbn ==1.0.0.0
+  - isbn ==1.1.0.1
   - islink ==0.1.0.0
   - iso3166-country-codes ==0.20140203.8
   - iso639 ==0.1.0.3
   - iso8601-time ==0.1.5
-  - iterable ==3.0
   - it-has ==0.2.0.0
-  - ixset-typed ==0.5
+  - iterable ==3.0
   - ix-shapable ==0.1.0
+  - ixset-typed ==0.5
+  - ixset-typed-binary-instance ==0.1.0.2
+  - ixset-typed-conversions ==0.1.2.0
+  - ixset-typed-hashable-instance ==0.1.0.2
   - jack ==0.7.1.4
-  - jira-wiki-markup ==1.1.4
-  - jose ==0.8.3.1
+  - jira-wiki-markup ==1.3.2
+  - jose ==0.8.4
   - jose-jwt ==0.8.0
   - js-dgtable ==0.5.2
   - js-flot ==0.8.3
   - js-jquery ==3.3.1
-  - json-alt ==1.0.0
   - json-feed ==1.0.11
-  - jsonpath ==0.2.0.0
   - json-rpc ==1.0.3
   - json-rpc-generic ==0.2.1.5
+  - jsonpath ==0.2.0.0
   - JuicyPixels ==3.3.5
   - JuicyPixels-blurhash ==0.1.0.3
   - JuicyPixels-extra ==0.4.1
@@ -1295,7 +1327,6 @@ default-package-overrides:
   - kubernetes-webhook-haskell ==0.2.0.3
   - l10n ==0.1.0.1
   - labels ==0.3.3
-  - lackey ==1.0.13
   - LambdaHack ==0.9.5.0
   - lame ==0.2.0
   - language-avro ==0.1.3.1
@@ -1303,11 +1334,11 @@ default-package-overrides:
   - language-c ==0.8.3
   - language-c-quote ==0.12.2.1
   - language-docker ==9.1.2
-  - language-haskell-extract ==0.2.4
   - language-java ==0.2.9
   - language-javascript ==0.7.1.0
   - language-protobuf ==1.0.1
-  - language-puppet ==1.4.6.5
+  - language-python ==0.5.8
+  - lapack ==0.3.2
   - lapack-carray ==0.0.3
   - lapack-comfort-array ==0.0.0.1
   - lapack-ffi ==0.0.2
@@ -1323,50 +1354,57 @@ default-package-overrides:
   - leancheck-instances ==0.0.4
   - leapseconds-announced ==2017.1.0.1
   - learn-physics ==0.6.5
-  - lens ==4.18.1
+  - lens ==4.19.2
   - lens-action ==0.2.4
   - lens-aeson ==1.1
+  - lens-csv ==0.1.1.0
   - lens-datetime ==0.3
   - lens-family ==2.0.0
   - lens-family-core ==2.0.0
   - lens-family-th ==0.5.1.0
   - lens-misc ==0.0.2.0
+  - lens-process ==0.3.0.2
   - lens-properties ==4.11.1
   - lens-regex ==0.1.1
+  - lens-regex-pcre ==1.1.0.0
   - lenz ==0.4.2.0
   - leveldb-haskell ==0.6.5
   - libffi ==0.1
   - libgit ==0.3.1
   - libgraph ==1.14
+  - libjwt-typed ==0.2
   - libmpd ==0.9.2.0
+  - liboath-hs ==0.0.1.2
   - libyaml ==0.1.2
   - LibZip ==1.0.1
   - life-sync ==1.1.1.0
+  - lift-generics ==0.2
   - lifted-async ==0.10.1.2
   - lifted-base ==0.2.3.12
-  - lift-generics ==0.1.3
   - line ==4.0.1
   - linear ==1.21.3
+  - linear-circuit ==0.1.0.2
   - linenoise ==0.3.2
   - linux-file-extents ==0.2.0.0
   - linux-namespaces ==0.1.3.0
+  - liquid-fixpoint ==0.8.10.2
   - List ==0.6.2
-  - ListLike ==4.7.2
   - list-predicate ==0.1.0.1
-  - listsafe ==0.1.0.1
   - list-singleton ==1.0.0.4
   - list-t ==1.0.4
+  - ListLike ==4.7.2
+  - listsafe ==0.1.0.1
   - ListTree ==0.2.3
-  - little-logger ==0.1.0
-  - little-rio ==0.1.1
+  - little-logger ==0.3.1
+  - little-rio ==0.2.2
   - llvm-hs ==9.0.1
   - llvm-hs-pure ==9.0.0
   - lmdb ==0.2.5
   - load-env ==0.2.1.0
-  - loc ==0.1.3.8
+  - loc ==0.1.3.10
+  - locators ==0.3.0.3
   - loch-th ==0.2.2
   - lockfree-queue ==0.2.3.1
-  - log-base ==0.8.0.1
   - log-domain ==0.13
   - logfloat ==0.13.3.3
   - logging ==3.0.5
@@ -1374,30 +1412,33 @@ default-package-overrides:
   - logging-facade-syslog ==1
   - logict ==0.7.0.3
   - loop ==0.3.0
-  - loopbreaker ==0.1.1.1
   - lrucache ==1.2.0.1
   - lrucaching ==0.3.3
-  - lsp-test ==0.10.3.0
+  - lsp-test ==0.11.0.5
   - lucid ==2.9.12
+  - lucid-cdn ==0.2.2.0
   - lucid-extras ==0.2.2
   - lukko ==0.1.1.2
+  - lz4-frame-conduit ==0.1.0.1
   - lzma ==0.0.0.3
   - lzma-conduit ==1.2.1
   - machines ==0.7.1
   - magic ==1.1
-  - mainland-pretty ==0.7.0.1
+  - magico ==0.0.2.1
   - main-tester ==0.2.0.1
+  - mainland-pretty ==0.7.0.1
   - makefile ==1.1.0.0
   - managed ==1.0.8
+  - MapWith ==0.2.0.0
   - markdown ==0.1.17.4
   - markdown-unlit ==0.5.0
   - markov-chain ==0.0.3.4
-  - massiv ==0.5.4.0
-  - massiv-io ==0.2.1.0
+  - massiv ==0.5.5.0
+  - massiv-io ==0.4.0.0
   - massiv-test ==0.1.4
-  - mathexpr ==0.3.0.0
   - math-extras ==0.1.1.0
   - math-functions ==0.3.4.1
+  - mathexpr ==0.3.0.0
   - matplotlib ==0.7.5
   - matrices ==0.5.0
   - matrix ==0.3.6.1
@@ -1407,11 +1448,13 @@ default-package-overrides:
   - maximal-cliques ==0.1.1
   - mbox ==0.3.4
   - mbox-utility ==0.0.3.1
+  - mcmc ==0.3.0
   - mcmc-types ==1.0.3
-  - medea ==1.1.2
+  - med-module ==0.1.2.1
+  - medea ==1.2.0
   - median-stream ==0.7.0.0
-  - megaparsec ==8.0.0
-  - megaparsec-tests ==8.0.0
+  - megaparsec ==9.0.1
+  - megaparsec-tests ==9.0.1
   - membrain ==0.0.0.2
   - memory ==0.15.0
   - MemoTrie ==0.6.10
@@ -1438,18 +1481,16 @@ default-package-overrides:
   - mime-mail ==0.5.0
   - mime-mail-ses ==0.4.3
   - mime-types ==0.1.0.9
+  - min-max-pqueue ==0.1.0.2
   - mini-egison ==1.0.0
   - minimal-configuration ==0.1.4
-  - minimorph ==0.2.2.0
-  - minio-hs ==1.5.2
-  - miniutter ==0.5.1.0
-  - min-max-pqueue ==0.1.0.2
+  - minimorph ==0.3.0.0
+  - minio-hs ==1.5.3
+  - miniutter ==0.5.1.1
   - mintty ==0.1.2
-  - miso ==1.6.0.0
   - missing-foreign ==0.1.1
   - MissingH ==1.4.3.0
   - mixed-types-num ==0.4.0.2
-  - mixpanel-client ==0.2.1
   - mltool ==0.2.0.1
   - mmap ==0.5.9
   - mmark ==0.0.7.2
@@ -1460,14 +1501,13 @@ default-package-overrides:
   - mockery ==0.3.5
   - mod ==0.1.2.0
   - model ==0.5
-  - modern-uri ==0.3.2.0
+  - modern-uri ==0.3.3.0
   - modular ==0.1.0.8
-  - monad-bayes ==0.1.1.0
+  - monad-chronicle ==1.0.0.1
   - monad-control ==1.0.2.3
   - monad-control-aligned ==0.0.1.1
   - monad-coroutine ==0.9.0.4
   - monad-extras ==0.6.0
-  - monadic-arrays ==0.2.2
   - monad-journal ==0.8.1
   - monad-logger ==0.3.35
   - monad-logger-json ==0.1.0.0
@@ -1476,49 +1516,53 @@ default-package-overrides:
   - monad-memo ==0.5.3
   - monad-metrics ==0.2.1.4
   - monad-par ==0.3.5
-  - monad-parallel ==0.7.2.3
   - monad-par-extras ==0.3.3
+  - monad-parallel ==0.7.2.3
   - monad-peel ==0.2.1.2
   - monad-products ==4.0.1
-  - MonadPrompt ==1.0.0.5
-  - MonadRandom ==0.5.2
   - monad-resumption ==0.1.4.0
   - monad-skeleton ==0.1.5
   - monad-st ==0.2.4.1
-  - monads-tf ==0.1.0.3
   - monad-time ==0.3.1.0
   - monad-unlift ==0.2.0
   - monad-unlift-ref ==0.2.1
+  - monadic-arrays ==0.2.2
+  - monadlist ==0.0.2
+  - MonadPrompt ==1.0.0.5
+  - MonadRandom ==0.5.2
+  - monads-tf ==0.1.0.3
   - mongoDB ==2.7.0.0
-  - monoid-extras ==0.5.1
-  - monoid-subclasses ==1.0.1
-  - monoid-transformer ==0.0.4
   - mono-traversable ==1.0.15.1
   - mono-traversable-instances ==0.1.1.0
   - mono-traversable-keys ==0.1.0
+  - monoid-subclasses ==1.0.1
+  - monoid-transformer ==0.0.4
   - more-containers ==0.2.2.0
-  - morpheus-graphql ==0.12.0
-  - morpheus-graphql-core ==0.12.0
+  - morpheus-graphql ==0.16.0
+  - morpheus-graphql-client ==0.16.0
+  - morpheus-graphql-core ==0.16.0
+  - morpheus-graphql-subscriptions ==0.16.0
   - mountpoints ==1.0.2
   - mpi-hs ==0.7.2.0
   - mpi-hs-binary ==0.1.1.0
   - mpi-hs-cereal ==0.1.0.0
   - mtl-compat ==0.2.2
   - mtl-prelude ==2.0.3.1
-  - multiarg ==0.30.0.10
   - multi-containers ==0.1.1
+  - multiarg ==0.30.0.10
   - multimap ==1.2.1
+  - multipart ==0.2.1
   - multiset ==0.3.4.3
   - multistate ==0.8.0.3
-  - murmur3 ==1.0.4
   - murmur-hash ==0.1.0.9
+  - murmur3 ==1.0.4
   - MusicBrainz ==0.4.1
   - mustache ==2.3.1
   - mutable-containers ==0.3.4
   - mwc-probability ==2.3.1
   - mwc-random ==0.14.0.0
   - mx-state-codes ==1.0.0.0
-  - mysql ==0.1.7
+  - mysql ==0.1.7.2
   - mysql-simple ==0.4.5
   - n2o ==0.11.1
   - nagios-check ==0.3.2
@@ -1530,12 +1574,12 @@ default-package-overrides:
   - natural-sort ==0.1.2
   - natural-transformation ==0.4
   - ndjson-conduit ==0.1.0.5
-  - neat-interpolation ==0.3.2.6
+  - neat-interpolation ==0.5.1.2
+  - netcode-io ==0.0.2
   - netlib-carray ==0.1
   - netlib-comfort-array ==0.0.0.1
   - netlib-ffi ==0.1.1
   - netpbm ==1.0.3
-  - netrc ==0.2.0.0
   - nettle ==0.3.0
   - netwire ==5.0.3
   - netwire-input ==0.0.7
@@ -1558,29 +1602,34 @@ default-package-overrides:
   - nicify-lib ==1.0.1
   - NineP ==0.0.2.1
   - nix-paths ==1.0.1
+  - no-value ==1.0.0.0
+  - non-empty ==0.3.2
+  - non-empty-sequence ==0.2.0.4
+  - non-negative ==0.1.2
   - nonce ==1.0.7
   - nondeterminism ==1.4
-  - non-empty ==0.3.2
   - nonempty-containers ==0.3.4.1
-  - nonemptymap ==0.0.6.0
-  - non-empty-sequence ==0.2.0.4
   - nonempty-vector ==0.2.0.2
-  - non-negative ==0.1.2
+  - nonemptymap ==0.0.6.0
   - not-gloss ==0.7.7.0
-  - no-value ==1.0.0.0
   - nowdoc ==0.1.1.0
   - nqe ==0.6.3
+  - nri-env-parser ==0.1.0.2
+  - nri-prelude ==0.2.0.0
   - nsis ==0.3.3
   - numbers ==3000.2.0.2
   - numeric-extras ==0.1
   - numeric-prelude ==0.4.3.2
-  - numhask ==0.4.0
+  - numhask ==0.6.0.2
   - NumInstances ==1.4
   - numtype-dk ==0.5.0.2
   - nuxeo ==0.3.2
+  - nvim-hs ==2.1.0.4
+  - nvim-hs-contrib ==2.0.0.0
+  - nvim-hs-ghcid ==2.0.0.0
+  - o-clock ==1.2.0
   - oauthenticated ==0.2.1.0
   - ObjectName ==1.1.0.1
-  - o-clock ==1.1.0
   - odbc ==0.2.2
   - oeis2 ==1.0.4
   - ofx ==0.4.4.0
@@ -1592,26 +1641,27 @@ default-package-overrides:
   - OneTuple ==0.2.2.1
   - Only ==0.1
   - oo-prototypes ==0.1.0.0
-  - opaleye ==0.6.7006.1
-  - OpenAL ==1.7.0.5
+  - opaleye ==0.7.1.0
   - open-browser ==0.2.1.0
+  - OpenAL ==1.7.0.5
+  - openapi3 ==3.0.0.1
   - openexr-write ==0.1.0.2
   - OpenGL ==3.0.3.0
   - OpenGLRaw ==3.3.4.0
   - openpgp-asciiarmor ==0.1.2
   - opensource ==0.1.1.0
   - openssl-streams ==1.2.3.0
-  - opentelemetry ==0.4.2
-  - opentelemetry-extra ==0.4.2
-  - opentelemetry-lightstep ==0.4.2
-  - opentelemetry-wai ==0.4.2
+  - opentelemetry ==0.6.1
+  - opentelemetry-extra ==0.6.1
+  - opentelemetry-lightstep ==0.6.1
+  - opentelemetry-wai ==0.6.1
   - operational ==0.2.3.5
   - operational-class ==0.3.0.0
-  - optics ==0.2
-  - optics-core ==0.2
-  - optics-extra ==0.2
-  - optics-th ==0.2
-  - optics-vl ==0.2
+  - optics ==0.3
+  - optics-core ==0.3.0.1
+  - optics-extra ==0.3
+  - optics-th ==0.3.0.2
+  - optics-vl ==0.2.1
   - optional-args ==1.0.2
   - options ==1.2.1.1
   - optparse-applicative ==0.15.1.0
@@ -1619,23 +1669,18 @@ default-package-overrides:
   - optparse-simple ==0.1.1.3
   - optparse-text ==0.1.1.0
   - ordered-containers ==0.2.2
-  - ormolu ==0.1.3.0
+  - ormolu ==0.1.3.1
   - overhang ==1.0.0
   - packcheck ==0.5.1
+  - packdeps ==0.6.0.0
   - pager ==0.1.1.0
   - pagination ==0.2.1
   - pagure-cli ==0.2
-  - pandoc ==2.9.2.1
-  - pandoc-citeproc ==0.17.0.1
-  - pandoc-csv2table ==1.0.8
-  - pandoc-plot ==0.6.1.0
-  - pandoc-pyplot ==2.3.0.1
-  - pandoc-types ==1.20
-  - pantry ==0.4.0.2
-  - papillon ==0.1.1.1
+  - pandoc-types ==1.22
+  - pantry ==0.5.1.3
   - parallel ==3.2.2.0
   - parallel-io ==0.3.3
-  - paripari ==0.6.0.1
+  - paripari ==0.7.0.0
   - parseargs ==0.2.0.9
   - parsec-class ==1.0.0.0
   - parsec-numbers ==0.1.0
@@ -1650,13 +1695,17 @@ default-package-overrides:
   - password ==2.0.1.1
   - password-instances ==2.0.0.1
   - path ==0.7.0
+  - path-binary-instance ==0.1.0.1
+  - path-extensions ==0.1.1.0
   - path-extra ==0.2.0
   - path-io ==1.6.2
+  - path-like ==0.2.0.2
   - path-pieces ==0.2.1
   - path-text-utf8 ==0.0.1.6
   - pathtype ==0.8.1.1
   - pathwalk ==0.3.1.2
   - pattern-arrows ==0.0.2
+  - pava ==0.1.0.0
   - pcg-random ==0.1.3.6
   - pcre-heavy ==1.0.0.2
   - pcre-light ==0.4.1.0
@@ -1670,18 +1719,18 @@ default-package-overrides:
   - persist ==0.1.1.5
   - persistable-record ==0.6.0.5
   - persistable-types-HDBC-pg ==0.0.3.5
-  - persistent ==2.10.5.2
+  - persistent ==2.10.5.3
+  - persistent-documentation ==0.1.0.2
   - persistent-mysql ==2.10.2.3
   - persistent-pagination ==0.1.1.1
   - persistent-postgresql ==2.10.1.2
   - persistent-qq ==2.9.2
   - persistent-sqlite ==2.10.6.2
   - persistent-template ==2.8.2.3
-  - persistent-test ==2.0.3.1
   - persistent-typed-db ==0.1.0.1
   - pg-harness-client ==0.6.0
-  - pgp-wordlist ==0.1.0.3
   - pg-transact ==0.3.1.1
+  - pgp-wordlist ==0.1.0.3
   - phantom-state ==0.2.1.2
   - pid1 ==0.1.2.0
   - pipes ==4.3.14
@@ -1703,71 +1752,71 @@ default-package-overrides:
   - pipes-safe ==2.3.2
   - pipes-wai ==3.2.0
   - pkcs10 ==0.2.0.0
+  - pkgtreediff ==0.4
   - placeholders ==0.1
   - plaid ==0.1.0.4
-  - planb-token-introspection ==0.1.4.0
   - plotlyhs ==0.2.1
   - pointed ==5.0.2
   - pointedlist ==0.6.1
   - pointless-fun ==1.1.0.6
   - poll ==0.0.0.1
-  - poly ==0.4.0.0
+  - poly ==0.5.0.0
   - poly-arity ==0.1.0
   - polynomials-bernstein ==1.1.2
   - polyparse ==1.13
-  - polysemy ==1.3.0.0
   - pooled-io ==0.0.2.2
   - port-utils ==0.2.1.0
   - posix-paths ==0.2.1.6
   - possibly ==1.0.0.0
+  - post-mess-age ==0.2.1.0
   - postgres-options ==0.2.0.0
-  - postgresql-binary ==0.12.2
-  - postgresql-libpq ==0.9.4.2
+  - postgresql-binary ==0.12.3.1
+  - postgresql-libpq ==0.9.4.3
+  - postgresql-libpq-notify ==0.2.0.0
   - postgresql-orm ==0.5.1
   - postgresql-simple ==0.6.2
-  - postgrest ==7.0.0
-  - post-mess-age ==0.2.1.0
+  - postgresql-typed ==0.6.1.2
+  - postgrest ==7.0.1
   - pptable ==0.3.0.0
   - pqueue ==1.4.1.3
+  - prairie ==0.0.1.0
   - prefix-units ==0.2.0
   - prelude-compat ==0.0.0.2
   - prelude-safeenum ==0.1.1.2
-  - prettyclass ==1.0.0.0
   - pretty-class ==1.0.1.1
+  - pretty-diff ==0.2.0.3
   - pretty-hex ==1.1
+  - pretty-relative-time ==0.2.0.0
+  - pretty-show ==1.10
+  - pretty-simple ==3.3.0.0
+  - pretty-sop ==0.2.0.3
+  - pretty-terminal ==0.1.0.0
+  - prettyclass ==1.0.0.0
   - prettyprinter ==1.6.2
   - prettyprinter-ansi-terminal ==1.1.2
   - prettyprinter-compat-annotated-wl-pprint ==1
   - prettyprinter-compat-ansi-wl-pprint ==1.0.1
   - prettyprinter-compat-wl-pprint ==1.0.0.1
   - prettyprinter-convert-ansi-wl-pprint ==1.1.1
-  - pretty-relative-time ==0.2.0.0
-  - pretty-show ==1.10
-  - pretty-simple ==3.2.3.0
-  - pretty-sop ==0.2.0.3
-  - pretty-terminal ==0.1.0.0
-  - pretty-types ==0.3.0.1
   - primes ==0.2.1.0
-  - primitive ==0.7.0.1
+  - primitive ==0.7.1.0
   - primitive-addr ==0.1.0.2
   - primitive-unaligned ==0.1.1.1
   - print-console-colors ==0.1.0.0
+  - probability ==0.2.7
   - process-extras ==0.7.4
   - product-isomorphic ==0.0.3.3
-  - product-profunctors ==0.10.0.1
+  - product-profunctors ==0.11.0.1
   - profiterole ==0.1
   - profunctors ==5.5.2
-  - projectroot ==0.2.0.1
   - project-template ==0.2.1.0
+  - projectroot ==0.2.0.1
+  - prometheus ==2.2.2
   - prometheus-client ==1.0.1
+  - prometheus-wai-middleware ==1.0.1.0
   - promises ==0.3
   - prompt ==0.1.1.2
   - prospect ==0.1.0.0
-  - proto3-wire ==1.1.0
-  - protobuf ==0.2.1.3
-  - protobuf-simple ==0.1.1.0
-  - protocol-radius ==0.0.1.1
-  - protocol-radius-test ==0.1.0.1
   - proto-lens ==0.7.0.0
   - proto-lens-arbitrary ==0.1.2.9
   - proto-lens-optparse ==0.1.1.7
@@ -1775,7 +1824,14 @@ default-package-overrides:
   - proto-lens-protoc ==0.7.0.0
   - proto-lens-runtime ==0.7.0.0
   - proto-lens-setup ==0.4.0.4
-  - protolude ==0.2.4
+  - proto3-wire ==1.1.0
+  - protobuf ==0.2.1.3
+  - protobuf-simple ==0.1.1.0
+  - protocol-buffers ==2.4.17
+  - protocol-buffers-descriptor ==2.4.17
+  - protocol-radius ==0.0.1.1
+  - protocol-radius-test ==0.1.0.1
+  - protolude ==0.3.0
   - proxied ==0.3.1
   - psqueues ==0.2.7.2
   - publicsuffix ==0.20200526
@@ -1783,8 +1839,8 @@ default-package-overrides:
   - pureMD5 ==2.1.3
   - purescript-bridge ==0.14.0.0
   - pushbullet-types ==0.4.1.0
-  - pusher-http-haskell ==1.5.1.14
-  - pvar ==0.2.0.0
+  - pusher-http-haskell ==2.0.0.2
+  - pvar ==1.0.0.0
   - PyF ==0.9.0.2
   - qchas ==1.1.0.1
   - qm-interpolated-string ==0.3.0.0
@@ -1797,6 +1853,7 @@ default-package-overrides:
   - quickcheck-assertions ==0.3.0
   - quickcheck-classes ==0.6.4.0
   - quickcheck-classes-base ==0.6.1.0
+  - quickcheck-higherorder ==0.1.0.0
   - quickcheck-instances ==0.3.23
   - quickcheck-io ==0.2.0
   - quickcheck-simple ==0.1.1.1
@@ -1805,54 +1862,61 @@ default-package-overrides:
   - quickcheck-transformer ==0.3.1.1
   - quickcheck-unicode ==1.0.1.0
   - quiet ==0.2
-  - radius ==0.6.1.0
+  - radius ==0.7.1.0
   - rainbow ==0.34.2.2
   - rainbox ==0.26.0.0
   - ral ==0.1
+  - rampart ==1.1.0.1
   - ramus ==0.1.2
   - rando ==0.0.0.4
   - random ==1.1
   - random-bytestring ==0.1.3.2
+  - random-fu ==0.2.7.4
   - random-shuffle ==0.0.4
+  - random-source ==0.3.0.8
   - random-tree ==0.6.0.5
   - range ==0.3.0.2
-  - Ranged-sets ==0.4.0
   - range-set-list ==0.1.3.1
+  - Ranged-sets ==0.4.0
   - rank1dynamic ==0.4.1
-  - rank2classes ==1.3.2.1
+  - rank2classes ==1.4.0.1
   - Rasterific ==0.7.5.3
   - rasterific-svg ==0.3.3.2
-  - ratel ==1.0.12
   - rate-limit ==1.4.2
+  - ratel ==1.0.12
   - ratel-wai ==1.1.3
+  - rattle ==0.2
+  - raw-strings-qq ==1.1
   - rawfilepath ==0.2.4
   - rawstring-qm ==0.2.3.0
-  - raw-strings-qq ==1.1
   - rcu ==0.2.4
   - rdf ==0.1.0.4
   - rdtsc ==1.3.0.1
   - re2 ==0.3
-  - readable ==0.3.1
   - read-editor ==0.1.0.2
   - read-env-var ==1.0.0.0
-  - reanimate ==0.3.3.0
-  - reanimate-svg ==0.9.8.0
+  - readable ==0.3.1
+  - reanimate ==1.1.2.1
+  - reanimate-svg ==0.13.0.0
   - rebase ==1.6.1
   - record-dot-preprocessor ==0.2.7
   - record-hasfield ==1.0
+  - record-wrangler ==0.1.1.0
   - records-sop ==0.1.0.3
-  - recursion-schemes ==5.1.3
+  - recursion-schemes ==5.2.1
   - reducers ==3.12.3
-  - refact ==0.3.0.2
   - ref-fd ==0.4.0.2
+  - ref-tf ==0.4.0.2
+  - refact ==0.3.0.2
+  - refined ==0.6.1
   - reflection ==2.1.6
   - reform ==0.2.7.4
   - reform-blaze ==0.2.4.3
   - reform-hamlet ==0.0.5.3
-  - reform-happstack ==0.2.5.3
+  - reform-happstack ==0.2.5.4
   - RefSerialize ==0.4.0
   - regex ==1.1.0.0
-  - regex-applicative ==0.3.3.1
+  - regex-applicative ==0.3.4
   - regex-applicative-text ==0.1.0.1
   - regex-base ==0.94.0.0
   - regex-compat ==0.95.2.0
@@ -1862,21 +1926,23 @@ default-package-overrides:
   - regex-posix ==0.96.0.0
   - regex-tdfa ==1.3.1.0
   - regex-with-pcre ==1.1.0.0
-  - registry ==0.1.9.3
+  - registry ==0.2.0.1
   - reinterpret-cast ==0.1.0
   - relapse ==1.0.0.0
   - relational-query ==0.12.2.3
   - relational-query-HDBC ==0.7.2.0
   - relational-record ==0.2.2.0
   - relational-schemas ==0.1.8.0
+  - reliable-io ==0.0.1
   - relude ==0.7.0.0
   - renderable ==0.2.0.1
   - replace-attoparsec ==1.4.2.0
   - replace-megaparsec ==1.4.3.0
-  - repline ==0.2.2.0
-  - req ==3.2.0
+  - repline ==0.4.0.0
+  - req ==3.7.0
   - req-conduit ==1.0.0
   - rerebase ==1.6.1
+  - resistor-cube ==0.0.1.2
   - resolv ==0.1.2.0
   - resource-pool ==0.2.3.2
   - resourcet ==1.2.4.2
@@ -1885,32 +1951,34 @@ default-package-overrides:
   - retry ==0.8.1.2
   - rev-state ==0.1.2
   - rfc1751 ==0.1.3
-  - rfc5051 ==0.1.0.4
-  - rhine ==0.6.0
-  - rhine-gloss ==0.6.0.1
+  - rfc5051 ==0.2
+  - rhine ==0.7.0
+  - rhine-gloss ==0.7.0
   - rigel-viz ==0.2.0.0
   - rio ==0.1.19.0
   - rio-orphans ==0.1.1.0
   - rio-prettyprint ==0.1.1.0
   - roc-id ==0.1.0.0
   - rocksdb-haskell ==1.0.1
-  - rocksdb-query ==0.3.2
+  - rocksdb-haskell-jprupp ==2.1.3
+  - rocksdb-query ==0.4.2
   - roles ==0.2.0.0
   - rope-utf16-splay ==0.3.1.0
   - rosezipper ==0.2
   - rot13 ==0.2.0.1
-  - rpmbuild-order ==0.3.1
+  - rpmbuild-order ==0.4.3.1
   - RSA ==2.4.1
   - runmemo ==1.0.0.1
+  - rvar ==0.2.0.6
   - safe ==0.3.19
-  - safecopy ==0.10.3
   - safe-decimal ==0.2.0.0
   - safe-exceptions ==0.1.7.1
-  - safe-exceptions-checked ==0.1.0
   - safe-foldable ==0.1.0.0
-  - safeio ==0.0.5.0
   - safe-json ==1.1.1
   - safe-money ==0.9
+  - safe-tensor ==0.2.1.0
+  - safecopy ==0.10.3
+  - safeio ==0.0.5.0
   - SafeSemaphore ==0.10.1
   - salak ==0.3.6
   - salak-yaml ==0.3.5.3
@@ -1925,20 +1993,23 @@ default-package-overrides:
   - scalpel-core ==0.6.2
   - scanf ==0.1.0.0
   - scanner ==0.3.1
-  - scheduler ==1.4.2.3
+  - scheduler ==1.5.0
   - scientific ==0.3.6.2
-  - scotty ==0.11.6
+  - scotty ==0.12
   - scrypt ==0.5.0
-  - sdl2 ==2.5.2.0
+  - sdl2 ==2.5.3.0
   - sdl2-gfx ==0.2
   - sdl2-image ==2.0.0
   - sdl2-mixer ==1.1.0
   - sdl2-ttf ==2.1.1
   - search-algorithms ==0.3.1
-  - secp256k1-haskell ==0.2.5
+  - secp256k1-haskell ==0.5.0
   - securemem ==0.1.10
   - selda ==0.5.1.0
   - selda-json ==0.1.1.0
+  - selda-postgresql ==0.1.8.1
+  - selda-sqlite ==0.1.7.1
+  - selections ==0.3.0.0
   - selective ==0.4.1.1
   - semialign ==1.1.0.1
   - semialign-indexed ==1.1
@@ -1946,66 +2017,54 @@ default-package-overrides:
   - semigroupoid-extras ==5
   - semigroupoids ==5.3.4
   - semigroups ==0.19.1
-  - semirings ==0.5.4
   - semiring-simple ==1.0.0.1
-  - semver ==0.3.4
+  - semirings ==0.5.4
+  - semver ==0.4.0.1
   - sendfile ==0.7.11.1
   - seqalign ==0.2.0.4
-  - sequence-formats ==1.4.1
+  - seqid ==0.6.2
+  - seqid-streams ==0.7.2
+  - sequence-formats ==1.5.1.4
   - sequenceTools ==1.4.0.5
   - serf ==0.1.1.0
   - serialise ==0.2.3.0
-  - servant ==0.16.2
-  - servant-auth ==0.3.2.0
-  - servant-auth-server ==0.4.5.1
-  - servant-auth-swagger ==0.2.10.0
-  - servant-blaze ==0.9
-  - servant-cassava ==0.10
-  - servant-checked-exceptions ==2.2.0.0
-  - servant-checked-exceptions-core ==2.2.0.0
-  - servant-client ==0.16.0.1
-  - servant-client-core ==0.16
+  - servant ==0.18.1
+  - servant-blaze ==0.9.1
+  - servant-client ==0.18.1
+  - servant-client-core ==0.18.1
   - servant-conduit ==0.15.1
-  - servant-docs ==0.11.4
-  - servant-docs-simple ==0.2.0.1
-  - servant-elm ==0.7.2
-  - servant-errors ==0.1.6.0
-  - servant-foreign ==0.15
-  - servant-js ==0.9.4.2
-  - servant-JuicyPixels ==0.3.0.5
-  - servant-lucid ==0.9
+  - servant-docs ==0.11.7
+  - servant-foreign ==0.15.2
+  - servant-http-streams ==0.18.1
   - servant-machines ==0.15.1
-  - servant-mock ==0.8.5
+  - servant-multipart ==0.12
+  - servant-openapi3 ==2.0.1.0
   - servant-pipes ==0.15.2
-  - servant-purescript ==0.10.0.0
-  - servant-rawm ==0.3.2.0
-  - servant-server ==0.16.2
-  - servant-static-th ==0.2.4.0
-  - servant-subscriber ==0.7.0.0
-  - servant-swagger ==1.1.7.1
-  - servant-swagger-ui ==0.3.4.3.23.11
+  - servant-rawm ==1.0.0.0
+  - servant-server ==0.18.1
+  - servant-swagger ==1.1.10
+  - servant-swagger-ui ==0.3.4.3.36.1
   - servant-swagger-ui-core ==0.3.3
-  - servant-swagger-ui-redoc ==0.3.3.1.22.3
-  - servant-websockets ==2.0.0
-  - servant-yaml ==0.1.0.1
-  - serverless-haskell ==0.11.3
+  - serverless-haskell ==0.12.4
   - serversession ==1.0.1
   - serversession-frontend-wai ==1.0
   - ses-html ==0.4.0.0
   - set-cover ==0.1.1
   - setenv ==0.1.1.3
   - setlocale ==1.0.0.9
-  - sexp-grammar ==2.1.0
+  - sexp-grammar ==2.3.0
   - SHA ==1.6.4.4
-  - shake-plus ==0.1.10.0
+  - shake-plus ==0.3.3.1
+  - shake-plus-extended ==0.4.1.0
   - shakespeare ==2.0.25
   - shared-memory ==0.2.0.0
-  - shell-conduit ==4.7.0
+  - shell-conduit ==5.0.0
   - shell-escape ==0.2.0
+  - shell-utility ==0.1
   - shellmet ==0.0.3.1
   - shelltestrunner ==1.9
-  - shell-utility ==0.1
   - shelly ==1.9.0
+  - shikensu ==0.3.11
   - should-not-typecheck ==2.1.0
   - show-combinators ==0.2.0.0
   - siggy-chardust ==1.0.0
@@ -2018,37 +2077,39 @@ default-package-overrides:
   - simple-log ==0.9.12
   - simple-reflect ==0.3.3
   - simple-sendfile ==0.2.30
-  - simplest-sqlite ==0.1.0.2
   - simple-templates ==1.0.0
   - simple-vec3 ==0.6.0.1
   - simplistic-generics ==2.0.0
   - since ==0.0.0
   - singleton-bool ==0.1.5
   - singleton-nats ==0.4.5
-  - singletons ==2.6
+  - singletons ==2.7
   - singletons-presburger ==0.3.0.1
   - siphash ==1.0.3
   - sitemap-gen ==0.1.0.0
-  - size-based ==0.1.2.0
-  - sized ==0.4.0.0
+  - sized ==0.8.0.0
   - skein ==1.0.9.4
   - skews ==0.1.0.3
   - skip-var ==0.1.1.0
-  - skylighting ==0.8.5
-  - skylighting-core ==0.8.5
+  - skylighting ==0.10.0.3
+  - skylighting-core ==0.10.0.3
   - slack-api ==0.12
+  - slack-progressbar ==0.1.0.1
   - slist ==0.1.1.0
-  - smallcheck ==1.1.7
+  - slynx ==0.5.0
+  - smallcheck ==1.2.0
   - smash ==0.1.1.0
   - smash-aeson ==0.1.0.0
   - smash-lens ==0.1.0.1
   - smash-microlens ==0.1.0.0
   - smoothie ==0.4.2.11
+  - smtp-mail ==0.3.0.0
   - snap-blaze ==0.2.1.5
   - snap-core ==1.0.4.2
-  - snap-server ==1.1.1.2
+  - snap-server ==1.1.2.0
   - snowflake ==0.1.1.1
   - soap ==0.2.3.6
+  - soap-openssl ==0.1.0.2
   - soap-tls ==0.1.1.4
   - socks ==0.6.1
   - some ==1.0.1
@@ -2066,21 +2127,22 @@ default-package-overrides:
   - speedy-slice ==0.3.1
   - Spintax ==0.3.5
   - splice ==0.6.1.1
+  - splint ==1.0.1.2
   - split ==0.2.3.4
   - splitmix ==0.0.5
   - spoon ==0.3.1
   - spreadsheet ==0.1.3.8
+  - sql-words ==0.1.6.4
   - sqlcli ==0.2.2.0
   - sqlcli-odbc ==0.2.0.1
-  - sql-words ==0.1.6.4
+  - sqlite-simple ==0.4.18.0
+  - squeal-postgresql ==0.7.0.1
   - squeather ==0.4.0.0
   - srcloc ==0.5.1.2
-  - stache ==2.1.1
-  - stackcollapse-ghc ==0.0.1.2
+  - stache ==2.2.0
   - stack-templatizer ==0.1.0.2
-  - starter ==0.3.0
+  - stackcollapse-ghc ==0.0.1.3
   - stateref ==0.3
-  - statestack ==0.3
   - StateVar ==1.2
   - static-text ==0.2.0.6
   - statistics ==0.15.2.0
@@ -2092,50 +2154,54 @@ default-package-overrides:
   - stm-delay ==0.1.1.1
   - stm-extras ==0.1.0.3
   - stm-split ==0.0.2.1
+  - STMonadTrans ==0.4.4
   - stopwatch ==0.1.0.6
   - storable-complex ==0.2.3.0
+  - storable-endian ==0.2.6
   - storable-record ==0.0.5
   - storable-tuple ==0.0.3.3
   - storablevector ==0.2.13.1
-  - stratosphere ==0.53.0
+  - store ==0.7.7
+  - store-core ==0.4.4.3
+  - store-streaming ==0.2.0.3
+  - stratosphere ==0.59.1
   - streaming ==0.2.3.0
-  - streaming-bytestring ==0.1.7
+  - streaming-attoparsec ==1.0.0.1
+  - streaming-bytestring ==0.2.0
   - streaming-commons ==0.2.2.1
-  - streamly ==0.7.2
-  - streamly-bytestring ==0.1.2
   - streams ==3.3
-  - strict ==0.3.2
-  - strict-base-types ==0.6.1
+  - strict ==0.4
   - strict-concurrency ==0.2.4.3
   - strict-list ==0.1.5
   - strict-tuple ==0.1.3
   - strict-tuple-lens ==0.1.0.1
-  - stringbuilder ==0.5.1
   - string-class ==0.1.7.0
   - string-combinators ==0.6.0.5
   - string-conv ==0.1.2
   - string-conversions ==0.4.0.1
-  - string-interpolate ==0.2.1.0
+  - string-interpolate ==0.3.0.2
   - string-qq ==0.0.4
-  - stringsearch ==0.3.6.6
+  - string-random ==0.1.3.0
   - string-transform ==1.1.1
+  - stringbuilder ==0.5.1
+  - stringsearch ==0.3.6.6
   - stripe-concepts ==1.0.2.4
-  - stripe-signature ==1.0.0.6
+  - stripe-core ==2.6.2
+  - stripe-haskell ==2.6.2
+  - stripe-http-client ==2.6.2
+  - stripe-tests ==2.6.2
   - strive ==5.0.12
-  - structs ==0.1.3
+  - structs ==0.1.4
   - structured ==0.1
-  - structured-cli ==2.5.2.0
-  - stylish-haskell ==0.11.0.3
-  - summoner ==2.0.1.1
-  - summoner-tui ==2.0.1.1
+  - structured-cli ==2.6.0.0
+  - subcategories ==0.1.0.0
   - sum-type-boilerplate ==0.1.1
   - sundown ==0.6
   - superbuffer ==0.3.1.1
-  - svg-builder ==0.1.1
-  - SVGFonts ==1.7.0.1
   - svg-tree ==0.6.2.4
   - swagger ==0.3.0
-  - swagger2 ==2.5
+  - swagger2 ==2.6
+  - sweet-egison ==0.1.1.3
   - swish ==0.10.0.4
   - syb ==0.7.1
   - symbol ==0.2.4
@@ -2143,12 +2209,11 @@ default-package-overrides:
   - symmetry-operations-symbols ==0.0.2.1
   - sysinfo ==0.1.1
   - system-argv0 ==0.1.1
-  - systemd ==2.3.0
   - system-fileio ==0.3.16.4
   - system-filepath ==0.4.14
   - system-info ==0.5.1
+  - systemd ==2.3.0
   - tabular ==0.2.2.8
-  - taffybar ==3.2.2
   - tagchup ==0.4.1.1
   - tagged ==0.8.6
   - tagged-binary ==0.2.0.1
@@ -2175,9 +2240,10 @@ default-package-overrides:
   - tasty-lua ==0.2.3.1
   - tasty-program ==1.0.5
   - tasty-quickcheck ==0.10.1.1
-  - tasty-rerun ==1.1.17
+  - tasty-rerun ==1.1.18
   - tasty-silver ==3.1.15
   - tasty-smallcheck ==0.8.1
+  - tasty-test-reporter ==0.1.1.4
   - tasty-th ==0.1.7
   - tasty-wai ==0.1.1.1
   - Taxonomy ==2.1.0
@@ -2190,6 +2256,7 @@ default-package-overrides:
   - temporary-resourcet ==0.1.0.1
   - tensorflow-test ==0.1.0.0
   - tensors ==0.1.4
+  - termbox ==0.3.0
   - terminal-progress-bar ==0.4.1
   - terminal-size ==0.3.2.1
   - test-framework ==0.8.2.0
@@ -2197,82 +2264,89 @@ default-package-overrides:
   - test-framework-leancheck ==0.0.1
   - test-framework-quickcheck2 ==0.3.0.5
   - test-framework-smallcheck ==0.2
-  - test-framework-th ==0.2.4
-  - testing-feat ==1.1.0.0
+  - test-fun ==0.1.0.0
   - testing-type-modifiers ==0.1.0.1
   - texmath ==0.12.0.3
+  - text-ansi ==0.1.0.1
   - text-binary ==0.2.1.1
   - text-builder ==0.6.6.1
   - text-conversions ==0.3.1
+  - text-format ==0.3.2
   - text-icu ==0.7.0.1
   - text-latin1 ==0.3.1
   - text-ldap ==0.1.1.13
-  - textlocal ==0.1.0.5
   - text-manipulate ==0.2.0.1
   - text-metrics ==0.3.0
   - text-postgresql ==0.0.3.1
   - text-printer ==0.5.0.1
+  - text-regex-replace ==0.1.1.3
   - text-region ==0.3.1.0
   - text-short ==0.1.3
   - text-show ==3.8.5
   - text-show-instances ==3.8.4
   - text-zipper ==0.10.1
-  - tfp ==1.0.1.1
+  - textlocal ==0.1.0.5
   - tf-random ==0.5
-  - th-abstraction ==0.3.2.0
+  - tfp ==1.0.1.1
+  - th-abstraction ==0.4.0.0
   - th-bang-compat ==0.0.1.0
+  - th-compat ==0.1
   - th-constraint-compat ==0.0.1.0
   - th-data-compat ==0.1.0.0
-  - th-desugar ==1.10
+  - th-desugar ==1.11
   - th-env ==0.1.0.2
-  - these ==1.1.1.1
-  - these-lens ==1.0.1.1
-  - these-optics ==1.0.1.1
   - th-expand-syns ==0.4.6.0
   - th-extras ==0.0.0.4
   - th-lift ==0.8.2
   - th-lift-instances ==0.1.17
   - th-nowq ==0.1.0.5
-  - th-orphans ==0.13.10
+  - th-orphans ==0.13.11
   - th-printf ==0.7
+  - th-reify-compat ==0.0.1.5
+  - th-reify-many ==0.1.9
+  - th-strict-compat ==0.1.0.1
+  - th-test-utils ==1.1.0
+  - th-utilities ==0.2.4.0
+  - these ==1.1.1.1
+  - these-lens ==1.0.1.1
+  - these-optics ==1.0.1.1
+  - these-skinny ==0.7.4
   - thread-hierarchy ==0.3.0.2
   - thread-local-storage ==0.2
+  - thread-supervisor ==0.2.0.0
   - threads ==0.5.1.6
-  - thread-supervisor ==0.1.0.1
   - threepenny-gui ==0.9.0.0
-  - th-reify-compat ==0.0.1.5
-  - th-reify-many ==0.1.9
   - throttle-io-stream ==0.2.0.1
   - through-text ==0.1.0.0
   - throwable-exceptions ==0.1.0.9
-  - th-strict-compat ==0.1.0.1
-  - th-test-utils ==1.0.2
   - thyme ==0.3.5.5
-  - tidal ==1.5.2
+  - tidal ==1.6.1
   - tile ==0.3.0.0
-  - time-compat ==1.9.3
-  - timeit ==2.0
-  - timelens ==0.2.0.2
+  - time-compat ==1.9.4
   - time-lens ==0.4.0.2
   - time-locale-compat ==0.1.1.5
   - time-locale-vietnamese ==1.0.0.0
   - time-manager ==0.0.0
   - time-parsers ==0.1.2.1
-  - timerep ==2.0.0.2
   - time-units ==1.0.0
+  - timeit ==2.0
+  - timelens ==0.2.0.2
+  - timer-wheel ==0.3.0
+  - timerep ==2.0.0.2
   - timezone-olson ==0.2.0
   - timezone-series ==0.1.9
   - tinylog ==0.15.0
   - titlecase ==1.0.1
-  - tldr ==0.6.4
+  - tldr ==0.9.0
   - tls ==1.5.4
   - tls-debug ==0.4.8
   - tls-session-manager ==0.0.4
+  - tlynx ==0.5.0
   - tmapchan ==0.0.3
   - tmapmvar ==0.0.4
   - tmp-postgres ==1.34.1.0
   - tomland ==1.3.1.0
-  - tonalude ==0.1.1.0
+  - tonalude ==0.1.1.1
   - topograph ==1.0.0.1
   - torsor ==0.1
   - tostring ==0.2.1.1
@@ -2287,43 +2361,41 @@ default-package-overrides:
   - tree-fun ==0.8.1.0
   - trifecta ==2.1
   - triplesec ==0.2.2.1
-  - trivial-constraint ==0.6.0.0
   - tsv2csv ==0.1.0.2
-  - ttc ==0.2.3.0
+  - ttc ==0.3.0.0
   - ttl-hashtables ==1.4.1.0
   - ttrie ==0.1.2.1
   - tuple ==0.3.0.2
-  - tuples-homogenous-h98 ==0.1.1.0
   - tuple-sop ==0.3.1.0
   - tuple-th ==0.2.5
+  - tuples-homogenous-h98 ==0.1.1.0
   - turtle ==1.5.20
-  - TypeCompose ==0.9.14
-  - typed-process ==0.2.6.0
-  - typed-uuid ==0.0.0.2
   - type-equality ==1
   - type-errors ==0.2.0.0
   - type-errors-pretty ==0.0.1.1
-  - type-fun ==0.1.2
   - type-hint ==0.1
   - type-level-integers ==0.0.1
   - type-level-kv-list ==1.1.0
+  - type-level-natural-number ==2.0
   - type-level-numbers ==0.1.1.1
   - type-map ==0.1.6.0
-  - type-natural ==0.8.3.1
-  - typenums ==0.1.2.1
-  - type-of-html ==1.5.2.0
-  - type-of-html-static ==0.1.0.2
+  - type-natural ==0.9.0.0
+  - type-of-html ==1.6.1.2
   - type-operators ==0.2.0.0
-  - typerep-map ==0.3.3.0
   - type-spec ==0.4.0.0
-  - tzdata ==0.1.20190911.0
+  - TypeCompose ==0.9.14
+  - typed-process ==0.2.6.0
+  - typed-uuid ==0.0.0.2
+  - typerep-map ==0.3.3.0
+  - tzdata ==0.2.20201021.0
   - ua-parser ==0.7.5.1
   - uglymemo ==0.1.0.1
   - ulid ==0.3.0.0
   - unagi-chan ==0.4.1.3
   - unbounded-delays ==0.1.1.0
   - unboxed-ref ==0.4.0.0
-  - unboxing-vector ==0.1.1.0
+  - unboxing-vector ==0.2.0.0
+  - uncaught-exception ==0.1.0
   - uncertain ==0.3.1.0
   - unconstrained ==0.1.0.2
   - unexceptionalio ==0.5.1
@@ -2333,7 +2405,8 @@ default-package-overrides:
   - unicode-transforms ==0.3.7.1
   - unification-fd ==0.10.0.1
   - union-find ==0.2
-  - uniplate ==1.6.12
+  - unipatterns ==0.0.0.0
+  - uniplate ==1.6.13
   - uniprot-kb ==0.1.2.0
   - uniq-deep ==1.2.0
   - unique ==0
@@ -2347,16 +2420,15 @@ default-package-overrides:
   - universe-instances-trans ==1.1
   - universe-reverse-instances ==1.1
   - universe-some ==1.2
-  - universum ==1.6.1
+  - universum ==1.7.1
   - unix-bytestring ==0.3.7.3
   - unix-compat ==0.5.2
   - unix-time ==0.4.7
-  - unliftio ==0.2.13
-  - unliftio-core ==0.1.2.0
+  - unliftio ==0.2.13.1
+  - unliftio-core ==0.2.0.1
   - unliftio-pool ==0.2.1.1
   - unlit ==0.4.0.0
-  - unordered-containers ==0.2.10.0
-  - unordered-intmap ==0.1.1
+  - unordered-containers ==0.2.13.0
   - unsafe ==0.0
   - urbit-hob ==0.3.3
   - uri-bytestring ==0.3.2.2
@@ -2381,7 +2453,7 @@ default-package-overrides:
   - validity-primitive ==0.0.0.1
   - validity-scientific ==0.2.0.3
   - validity-text ==0.3.1.1
-  - validity-time ==0.3.0.0
+  - validity-time ==0.4.0.0
   - validity-unordered-containers ==0.2.0.3
   - validity-uuid ==0.1.0.3
   - validity-vector ==0.2.0.3
@@ -2402,61 +2474,65 @@ default-package-overrides:
   - vector-split ==1.0.0.2
   - vector-th-unbox ==0.2.1.7
   - verbosity ==0.4.0.0
-  - versions ==3.5.4
+  - versions ==4.0.1
   - vformat ==0.14.1.0
   - vformat-aeson ==0.1.0.1
   - vformat-time ==0.1.0.0
   - ViennaRNAParser ==1.3.3
+  - vinyl ==0.13.0
   - void ==0.7.3
-  - vty ==5.28.2
+  - vty ==5.32
   - wai ==3.2.2.1
   - wai-app-static ==3.1.7.2
   - wai-conduit ==3.0.0.4
   - wai-cors ==0.2.7
   - wai-enforce-https ==0.0.2.1
   - wai-eventsource ==3.0.0
-  - wai-extra ==3.0.32
+  - wai-extra ==3.1.2
+  - wai-feature-flags ==0.1.0.1
   - wai-handler-launch ==3.0.3.1
   - wai-logger ==2.3.6
+  - wai-middleware-auth ==0.2.3.1
   - wai-middleware-caching ==0.1.0.2
   - wai-middleware-clacks ==0.1.0.1
-  - wai-middleware-static ==0.8.3
+  - wai-middleware-static ==0.9.0
+  - wai-saml2 ==0.2.1.2
   - wai-session ==0.3.3
   - wai-slack-middleware ==0.2.0
   - wai-websockets ==3.0.1.2
+  - wakame ==0.1.0.0
   - warp ==3.3.13
-  - warp-tls ==3.2.12
+  - warp-tls ==3.3.0
   - warp-tls-uid ==0.2.0.6
   - wave ==0.2.0
   - wcwidth ==0.0.2
+  - webby ==1.0.1
   - webdriver ==0.9.0.1
   - webex-teams-api ==0.2.0.1
   - webex-teams-conduit ==0.2.0.1
   - webex-teams-pipes ==0.2.0.1
+  - webgear-server ==0.2.0
   - webrtc-vad ==0.1.0.3
   - websockets ==0.12.7.1
   - websockets-snap ==0.10.3.1
   - weigh ==0.0.16
   - wide-word ==0.1.1.1
   - wikicfp-scraper ==0.1.0.11
-  - wild-bind ==0.1.2.6
-  - wild-bind-x11 ==0.2.0.10
   - Win32 ==2.6.1.0
   - Win32-notify ==0.3.0.3
   - windns ==0.1.0.1
-  - witherable-class ==0
-  - within ==0.1.1.0
   - with-location ==0.1.0
   - with-utf8 ==1.0.2.1
-  - witness ==0.4
+  - witherable-class ==0
+  - within ==0.2.0.1
   - wizards ==1.0.3
   - wl-pprint-annotated ==0.1.0.1
   - wl-pprint-console ==0.1.0.2
   - wl-pprint-text ==1.2.0.1
-  - word24 ==2.0.1
-  - word8 ==0.1.3
   - word-trie ==0.3.0
   - word-wrap ==0.4.1
+  - word24 ==2.0.1
+  - word8 ==0.1.3
   - world-peace ==1.0.2.0
   - wrap ==0.0.0
   - wreq ==0.5.3.2
@@ -2484,61 +2560,60 @@ default-package-overrides:
   - xml-basic ==0.1.3.1
   - xml-conduit ==1.9.0.0
   - xml-conduit-writer ==0.1.1.2
-  - xmlgen ==0.6.2.2
   - xml-hamlet ==0.5.0.1
   - xml-helpers ==1.0.0
-  - xml-html-qq ==0.1.0.1
   - xml-indexed-cursor ==0.1.1.0
   - xml-lens ==0.2
   - xml-picklers ==0.3.6
   - xml-to-json ==2.0.1
   - xml-to-json-fast ==2.0.0
   - xml-types ==0.3.8
+  - xmlgen ==0.6.2.2
   - xmonad ==0.15
   - xmonad-contrib ==0.16
   - xmonad-extras ==0.15.2
   - xss-sanitize ==0.3.6
-  - xturtle ==0.2.0.0
   - xxhash-ffi ==0.2.0.0
   - yaml ==0.11.5.0
   - yamlparse-applicative ==0.1.0.2
+  - yes-precure5-command ==5.5.3
   - yesod ==1.6.1.0
-  - yesod-auth ==1.6.10
-  - yesod-auth-fb ==1.10.1
-  - yesod-auth-hashdb ==1.7.1.2
+  - yesod-auth ==1.6.10.1
+  - yesod-auth-hashdb ==1.7.1.5
   - yesod-bin ==1.6.0.6
-  - yesod-core ==1.6.18.5
+  - yesod-core ==1.6.18.6
   - yesod-fb ==0.6.1
   - yesod-form ==1.6.7
-  - yesod-form-bootstrap4 ==3.0.0
   - yesod-gitrev ==0.2.1
   - yesod-newsfeed ==1.7.0.0
-  - yesod-persistent ==1.6.0.4
-  - yesod-recaptcha2 ==1.0.1
+  - yesod-persistent ==1.6.0.5
   - yesod-sitemap ==1.6.0
   - yesod-static ==1.6.1.0
   - yesod-test ==1.6.10
   - yesod-websockets ==0.3.0.2
-  - yes-precure5-command ==5.5.3
   - yi-rope ==0.11
   - yjsvg ==0.2.0.1
   - yjtools ==0.9.18
   - yoga ==0.0.0.5
   - youtube ==0.2.1.1
-  - zasni-gerna ==0.0.7.1
+  - zenacy-html ==2.0.2
+  - zenacy-unicode ==1.0.0
   - zero ==0.1.5
   - zeromq4-haskell ==0.8.0
   - zeromq4-patterns ==0.3.1.0
   - zim-parser ==0.2.1.0
-  - zip ==1.5.0
+  - zio ==0.1.0.0
+  - zip ==1.6.0
   - zip-archive ==0.4.1
-  - zippers ==0.3
   - zip-stream ==0.2.0.1
+  - zipper-extra ==0.1.3.2
+  - zippers ==0.3
   - zlib ==0.6.2.2
   - zlib-bindings ==0.1.1.5
   - zlib-lens ==0.1.2.1
   - zot ==0.0.3
   - zstd ==0.1.2.0
+  - ztail ==1.2.0.2
 
 extra-packages:
   - aeson < 0.8                         # newer versions don't work with GHC 7.6.x or earlier
