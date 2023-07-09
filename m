From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.basement: mark broken on i686-linux
Date: Sun, 09 Jul 2023 20:03:41 +0000
Message-ID: <242528.patch.c63e4b5b8e89@nixpkgs.nixlore.dev>
In-Reply-To: <242528@nixpkgs.nixlore.dev>
References: <242528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242528/commits/c63e4b5b8e89e4fb8a7c21581f08f1a4be2c571e
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  4 +++
 .../haskell-modules/hackage-packages.nix      |  2 --
 ...-fix-base16-bytestring-compatibility.patch | 31 +++++++++++++++++++
 3 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/hexstring-fix-base16-bytestring-compatibility.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2328d3214593..e229de8ccc65 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -258,6 +258,10 @@ self: super: {
   # 2023-06-10: Too strict version bound on https://github.com/haskell/ThreadScope/issues/118
   threadscope = doJailbreak super.threadscope;
 
+  # hexstring is not compatible with newer versions of base16-bytestring
+  # See https://github.com/solatis/haskell-hexstring/issues/3
+  hexstring = appendPatch ./patches/hexstring-fix-base16-bytestring-compatibility.patch super.hexstring;
+
   # patat main branch has an unreleased commit that fixes the build by
   # relaxing restrictive upper boundaries. This can be removed once there's a
   # new release following version 0.8.8.0.
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b2ca017da498..476bd32bd667 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -140464,8 +140464,6 @@ self: {
        testHaskellDepends = [ base binary bytestring hspec text ];
        description = "Fast and safe representation of a hex string";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "hext" = callPackage
diff --git a/pkgs/development/haskell-modules/patches/hexstring-fix-base16-bytestring-compatibility.patch b/pkgs/development/haskell-modules/patches/hexstring-fix-base16-bytestring-compatibility.patch
new file mode 100644
index 000000000000..3a2082839b7c
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/hexstring-fix-base16-bytestring-compatibility.patch
@@ -0,0 +1,31 @@
+diff --git a/src/Data/HexString.hs b/src/Data/HexString.hs
+index 7ac9a4c..2888292 100644
+--- a/src/Data/HexString.hs
++++ b/src/Data/HexString.hs
+@@ -12,7 +12,7 @@ import           Data.Aeson
+ import           Data.Word              (Word8)
+ 
+ import qualified Data.ByteString        as BS
+-import qualified Data.ByteString.Base16 as BS16 (decode, encode)
++import qualified Data.ByteString.Base16 as BS16 (decodeLenient, encode)
+ import qualified Data.ByteString.Lazy   as BSL
+ 
+ import qualified Data.Text              as T
+@@ -52,7 +52,7 @@ fromBinary = hexString . BS16.encode . BSL.toStrict . B.encode
+ 
+ -- | Converts a 'HexString' to a 'B.Binary' value
+ toBinary :: B.Binary a => HexString -> a
+-toBinary (HexString bs) = B.decode . BSL.fromStrict . fst . BS16.decode $ bs
++toBinary (HexString bs) = B.decode . BSL.fromStrict . BS16.decodeLenient $ bs
+ 
+ -- | Reads a 'BS.ByteString' as raw bytes and converts to hex representation. We
+ --   cannot use the instance Binary of 'BS.ByteString' because it provides
+@@ -62,7 +62,7 @@ fromBytes = hexString . BS16.encode
+ 
+ -- | Access to the raw bytes in a 'BS.ByteString' format.
+ toBytes :: HexString -> BS.ByteString
+-toBytes (HexString bs) = (fst . BS16.decode) bs
++toBytes (HexString bs) = BS16.decodeLenient bs
+ 
+ -- | Access to a 'T.Text' representation of the 'HexString'
+ toText :: HexString -> T.Text
