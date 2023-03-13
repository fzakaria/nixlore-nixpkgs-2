From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/82] haskellPackages: add types and some formatting to hydra-report.hs
Date: Mon, 13 Mar 2023 10:48:01 +0000
Message-ID: <220972.patch.265a3a3b1581@nixpkgs.nixlore.dev>
In-Reply-To: <220972@nixpkgs.nixlore.dev>
References: <220972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220972/commits/265a3a3b1581f0d7825e04d772d2f34e490745db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/haskell/hydra-report.hs | 37 +++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
index 25640864dbe1..bc00cd129028 100755
--- a/maintainers/scripts/haskell/hydra-report.hs
+++ b/maintainers/scripts/haskell/hydra-report.hs
@@ -342,6 +342,9 @@ data SummaryEntry = SummaryEntry {
 }
 type StatusSummary = Map Text SummaryEntry
 
+tableSingleton :: row -> col -> a -> Table row col a
+tableSingleton row col a = Table (Map.singleton (row, col) a)
+
 instance (Ord row, Ord col, Semigroup a) => Semigroup (Table row col a) where
    Table l <> Table r = Table (Map.unionWith (<>) l r)
 instance (Ord row, Ord col, Semigroup a) => Monoid (Table row col a) where
@@ -364,18 +367,39 @@ getBuildState Build{finished, buildstatus} = case (finished, buildstatus) of
    (_, i) -> Unknown i
 
 buildSummary :: MaintainerMap -> ReverseDependencyMap -> Seq Build -> StatusSummary
-buildSummary maintainerMap reverseDependencyMap = foldl (Map.unionWith unionSummary) Map.empty . fmap toSummary
+buildSummary maintainerMap reverseDependencyMap =
+   foldl (Map.unionWith unionSummary) Map.empty . fmap toSummary
   where
-   unionSummary (SummaryEntry (Table lb) lm lr lu) (SummaryEntry (Table rb) rm rr ru) = SummaryEntry (Table $ Map.union lb rb) (lm <> rm) (max lr rr) (max lu ru)
-   toSummary build@Build{job, id, system} = Map.singleton name (SummaryEntry (Table (Map.singleton (set, Platform system) (BuildResult (getBuildState build) id))) maintainers reverseDeps unbrokenReverseDeps)
+   unionSummary :: SummaryEntry -> SummaryEntry -> SummaryEntry
+   unionSummary (SummaryEntry (Table lb) lm lr lu) (SummaryEntry (Table rb) rm rr ru) =
+      SummaryEntry (Table $ Map.union lb rb) (lm <> rm) (max lr rr) (max lu ru)
+
+   toSummary :: Build -> StatusSummary
+   toSummary build@Build{job, id, system} = Map.singleton name summaryEntry
      where
+      packageName :: Text
       packageName = fromMaybe job (Text.stripSuffix ("." <> system) job)
+
+      splitted :: Maybe (NonEmpty Text)
       splitted = nonEmpty $ Text.splitOn "." packageName
+
+      name :: Text
       name = maybe packageName NonEmpty.last splitted
+
+      set :: Text
       set = maybe "" (Text.intercalate "." . NonEmpty.init) splitted
+
+      maintainers :: Set Text
       maintainers = maybe mempty (Set.fromList . toList) (Map.lookup job maintainerMap)
+
       (reverseDeps, unbrokenReverseDeps) = Map.findWithDefault (0,0) name reverseDependencyMap
 
+      buildTable :: Table Text Platform BuildResult
+      buildTable =
+         tableSingleton set (Platform system) (BuildResult (getBuildState build) id)
+
+      summaryEntry = SummaryEntry buildTable maintainers reverseDeps unbrokenReverseDeps
+
 readBuildReports :: IO (Eval, UTCTime, Seq Build)
 readBuildReports = do
    file <- reportFileName
@@ -463,9 +487,16 @@ printBuildSummary eval@Eval{id} fetchTime summary topBrokenRdeps =
          <> printTable "Platform" (\x -> makeSearchLink id (platform x <> " " <> platformIcon x) ("." <> platform x)) (\x -> showT x <> " " <> icon x) showT numSummary
    brokenLine (name, rdeps) = "[" <> name <> "](https://packdeps.haskellers.com/reverse/" <> name <> ") :arrow_heading_up: " <> Text.pack (show rdeps) <> "  "
    numSummary = statusToNumSummary summary
+
+   jobsByState :: (BuildState -> Bool) -> Map Text SummaryEntry
    jobsByState predicate = Map.filter (predicate . worstState) summary
+
+   worstState :: SummaryEntry -> BuildState
    worstState = foldl' min Success . fmap state . summaryBuilds
+
+   fails :: Map Text SummaryEntry
    fails = jobsByState (== Failed)
+
    failedDeps = jobsByState (== DependencyFailed)
    unknownErr = jobsByState (\x -> x > DependencyFailed && x < TimedOut)
    withMaintainer = Map.mapMaybe (\e -> (summaryBuilds e,) <$> nonEmpty (Set.toList (summaryMaintainers e)))
