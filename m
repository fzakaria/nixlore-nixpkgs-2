From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] maintainers/scripts/haskell/hydra-report.hs: Deal with more buildstatus codes
Date: Sun, 09 May 2021 01:42:56 +0000
Message-ID: <122286.patch.10d2ea64cdd6@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286/commits/10d2ea64cdd619598f2b01e81183b4609ab8b4aa
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/haskell/hydra-report.hs | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
index 6449e1bbab9d..7e90bbc55882 100755
--- a/maintainers/scripts/haskell/hydra-report.hs
+++ b/maintainers/scripts/haskell/hydra-report.hs
@@ -155,7 +155,7 @@ getMaintainerMap = do
    get c p i e = readProcess c p i <&> \x -> either (error . (<> "Raw:'" <> x <> "'") . (e <>)) Prelude.id . eitherDecodeStrict' . encodeUtf8 . Text.pack $ x
 
 -- BuildStates are sorted by subjective importance/concerningness
-data BuildState = Failed | DependencyFailed | OutputLimitExceeded | Unknown (Maybe Int) | Aborted | Unfinished | Success deriving (Show, Eq, Ord)
+data BuildState = Failed | DependencyFailed | OutputLimitExceeded | Unknown (Maybe Int) | TimedOut | Canceled | Unfinished | Success deriving (Show, Eq, Ord)
 
 icon :: BuildState -> Text
 icon = \case
@@ -163,7 +163,8 @@ icon = \case
    DependencyFailed -> ":heavy_exclamation_mark:"
    OutputLimitExceeded -> ":warning:"
    Unknown x -> "unknown code " <> showT x
-   Aborted -> ":no_entry:"
+   TimedOut -> ":hourglass::no_entry_sign:"
+   Canceled -> ":no_entry_sign:"
    Unfinished -> ":hourglass_flowing_sand:"
    Success -> ":heavy_check_mark:"
 
@@ -198,7 +199,8 @@ buildSummary maintainerMap = foldl (Map.unionWith unionSummary) Map.empty . fmap
       state = case (finished, buildstatus) of
          (0, _) -> Unfinished
          (_, Just 0) -> Success
-         (_, Just 7) -> Aborted
+         (_, Just 4) -> Canceled
+         (_, Just 7) -> TimedOut
          (_, Just 2) -> DependencyFailed
          (_, Just 1) -> Failed
          (_, Just 11) -> OutputLimitExceeded
@@ -289,7 +291,7 @@ printBuildSummary
       jobsByState predicate = Map.filter (predicate . foldl' min Success . fmap state . fst) summary
       fails = jobsByState (== Failed)
       failedDeps = jobsByState (== DependencyFailed)
-      unknownErr = jobsByState (\x -> x > DependencyFailed && x < Aborted)
+      unknownErr = jobsByState (\x -> x > DependencyFailed && x < TimedOut)
       withMaintainer = Map.mapMaybe (\(x, m) -> (x,) <$> nonEmpty (Set.toList m))
       withoutMaintainer = Map.mapMaybe (\(x, m) -> if Set.null m then Just x else Nothing)
       optionalList heading list = if null list then mempty else [heading] <> list
