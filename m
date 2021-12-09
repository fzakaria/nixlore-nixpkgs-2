From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Thu, 09 Dec 2021 14:36:15 +0000
Message-ID: <140774.c989910146@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-989910146
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `ghcid` *does* include the paths module: https://github.com/ndmitchell/ghcid/blob/b18ad1643f753f39e924909ecd957cb6b5a5fa89/ghcid.cabal#L75, ~~although I can't see where it uses it.~~  It looks like most packages use `Paths` to get the version of the package.

Same for `ormolu`: https://github.com/tweag/ormolu/blob/2c52cff9ea44d2f4214403056411035044d567ee/ormolu.cabal#L111

Update: I've confirmed that the `Paths` module is the issue.  I've successfully built `ormolu` after applying the following patch:
```diff
diff --git a/app/Main.hs b/app/Main.hs
index 3d3498c..4f003a8 100644
--- a/app/Main.hs
+++ b/app/Main.hs
@@ -11,7 +11,7 @@ import Data.Bool (bool)
 import Data.List (intercalate, sort)
 import Data.Maybe (mapMaybe)
 import qualified Data.Text.IO as TIO
-import Data.Version (showVersion)
+import Data.Version (showVersion, makeVersion)
 import Development.GitRev
 import Options.Applicative
 import Ormolu
@@ -19,7 +19,6 @@ import Ormolu.Diff.Text (diffText, printTextDiff)
 import Ormolu.Parser (manualExts)
 import Ormolu.Terminal
 import Ormolu.Utils (showOutputable)
-import Paths_ormolu (version)
 import System.Exit (ExitCode (..), exitWith)
 import qualified System.FilePath as FP
 import System.IO (hPutStrLn, stderr)
@@ -139,7 +138,7 @@ optsParserInfo =
         "\n"
         [ unwords
             [ "ormolu",
-              showVersion version,
+              showVersion (makeVersion [1,0]),
               $gitBranch,
               $gitHash
             ],
diff --git a/ormolu.cabal b/ormolu.cabal
index 6b26b3b..6d54a5b 100644
--- a/ormolu.cabal
+++ b/ormolu.cabal
@@ -145,7 +145,6 @@ library
 executable ormolu
     main-is:          Main.hs
     hs-source-dirs:   app
-    other-modules:    Paths_ormolu
     default-language: Haskell2010
     build-depends:
         base >=4.12 && <5.0,
```
