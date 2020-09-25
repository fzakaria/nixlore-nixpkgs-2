From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Streaming `toPretty`
Date: Fri, 25 Sep 2020 14:45:55 +0000
Message-ID: <98761.c698971678@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761#issuecomment-698971678
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example, the following call:
```nix
toPretty {
  recursionLimit = 2;
  nextState = line: left:
    if left == 0 then { return = null; }
    else builtins.trace line (left - 1);
  initialState = 300;
} pkgs.lib
```
when evaluated using Nix master (for [this](https://github.com/NixOS/nix/pull/3626) fix), prints the following within a fraction of a second:
```
trace: {
trace:   __unfix__ = <function>;
trace:   add = <function>;
trace:   addContextFrom = <function>;
trace:   addErrorContext = <function>;
trace:   addErrorContextToAttrs = <function>;
trace:   addMetaAttrs = <function>;
trace:   all = <function>;
trace:   and = <function>;
trace:   any = <function>;
trace:   appendToName = <function>;
trace:   applyIfFunction = <function>;
trace:   assertMsg = <function>;
trace:   assertOneOf = <function>;
trace:   asserts = {
trace:     assertMsg = <function>;
trace:     assertOneOf = <function>;
trace:   };
trace:   attrByPath = <function>;
trace:   attrNames = <function>;
trace:   attrNamesToStr = <function>;
trace:   attrVals = <function>;
trace:   attrValues = <function>;
trace:   attrsets = {
trace:     attrByPath = <function>;
trace:     attrNames = <function>;
trace:     attrVals = <function>;
trace:     attrValues = <function>;
trace:     catAttrs = <function>;
trace:     chooseDevOutputs = <function>;
trace:     collect = <function>;
trace:     dontRecurseIntoAttrs = <function>;
trace:     filterAttrs = <function>;
trace:     filterAttrsRecursive = <function>;
trace:     foldAttrs = <function>;
trace:     genAttrs = <function>;
trace:     getAttr = <function>;
trace:     getAttrFromPath = <function>;
trace:     getAttrs = <function>;
trace:     getBin = <function>;
trace:     getDev = <function>;
trace:     getLib = <function>;
trace:     getMan = <function>;
trace:     getOutput = <function>;
trace:     hasAttr = <function>;
trace:     hasAttrByPath = <function>;
trace:     isAttrs = <function>;
trace:     isDerivation = <function>;
trace:     listToAttrs = <function>;
trace:     mapAttrs = <function>;
trace:     mapAttrs' = <function>;
trace:     mapAttrsRecursive = <function>;
trace:     mapAttrsRecursiveCond = <function>;
trace:     mapAttrsToList = <function>;
trace:     matchAttrs = <function>;
trace:     nameValuePair = <function>;
trace:     optionalAttrs = <function>;
trace:     overrideExisting = <function>;
trace:     recurseIntoAttrs = <function>;
trace:     recursiveUpdate = <function>;
trace:     recursiveUpdateUntil = <function>;
trace:     setAttrByPath = <function>;
trace:     toDerivation = <function>;
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace:     zip = <function>;
trace:     zipAttrs = <function>;
trace:     zipAttrsWith = <function>;
trace:     zipAttrsWithNames = <function>;
trace:     zipWithNames = <function>;
trace:   };
trace:   bitAnd = <function>;
trace:   bitNot = <function>;
trace:   bitOr = <function>;
trace:   bitXor = <function>;
trace:   boolToString = <function>;
trace:   callPackageWith = <function>;
trace:   callPackagesWith = <function>;
trace:   canCleanSource = <function>;
trace:   catAttrs = <function>;
trace:   checkFlag = <function>;
trace:   checkReqs = <function>;
trace:   chooseDevOutputs = <function>;
trace:   cleanSource = <function>;
trace:   cleanSourceFilter = <function>;
trace:   cleanSourceWith = <function, args: {src, filter?, name?}>;
trace:   cli = {
trace:     toGNUCommandLine = <function, args: {mkBool?, mkList?, mkOption?, mkOptionName?}>;
trace:     toGNUCommandLineShell = <function>;
trace:   };
trace:   closePropagation = <function>;
trace:   collect = <function>;
trace:   commitIdFromGitRepo = <function>;
trace:   compare = <function>;
trace:   compareLists = <function>;
trace:   composeExtensions = <function>;
trace:   concat = <function>;
trace:   concatImapStrings = <function>;
trace:   concatImapStringsSep = <function>;
trace:   concatLists = <function>;
trace:   concatMap = <function>;
trace:   concatMapStrings = <function>;
trace:   concatMapStringsSep = <function>;
trace:   concatStrings = <function>;
trace:   concatStringsSep = <function>;
trace:   condConcat = <function>;
trace:   const = <function>;
trace:   converge = <function>;
trace:   count = <function>;
trace:   crossLists = <function>;
trace:   customisation = {
trace:     callPackageWith = <function>;
trace:     callPackagesWith = <function>;
trace:     extendDerivation = <function>;
trace:     hydraJob = <function>;
trace:     makeOverridable = <function>;
trace:     makeScope = <function>;
trace:     overrideDerivation = <function>;
trace:   };
trace:   debug = {
trace:     addErrorContextToAttrs = <function>;
trace:     attrNamesToStr = <function>;
trace:     runTests = <function>;
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace:     showVal = <function>;
trace:     testAllTrue = <function>;
trace:     traceCall = <function>;
trace:     traceCall2 = <function>;
trace:     traceCall3 = <function>;
trace:     traceCallXml = <function>;
trace:     traceIf = <function>;
trace:     traceSeq = <function>;
trace:     traceSeqN = <function>;
trace:     traceShowVal = <function>;
trace:     traceShowValMarked = <function>;
trace:     traceVal = <function>;
trace:     traceValFn = <function>;
trace:     traceValIfNot = <function>;
trace:     traceValSeq = <function>;
trace:     traceValSeqFn = <function>;
trace:     traceValSeqN = <function>;
trace:     traceValSeqNFn = <function>;
trace:     traceXMLVal = <function>;
trace:     traceXMLValMarked = <function>;
trace:   };
trace:   deepSeq = <function>;
trace:   defaultFunctor = <function>;
trace:   defaultMerge = <function>;
trace:   defaultMergeArg = <function>;
trace:   defaultTypeMerge = <function>;
trace:   dischargeProperties = <function>;
trace:   doRename = <function, args: {from, to, use, visible, warn, withPriority?}>;
trace:   dontDistribute = <function>;
trace:   dontRecurseIntoAttrs = <function>;
trace:   drop = <function>;
trace:   elem = <function>;
trace:   elemAt = <function>;
trace:   enableFeature = <function>;
trace:   enableFeatureAs = <function>;
trace:   escape = <function>;
trace:   escapeShellArg = <function>;
trace:   escapeShellArgs = <function>;
trace:   evalModules = <function, args: {modules, args?, check?, prefix?, specialArgs?}>;
trace:   evalOptionValue = <function>;
trace:   extend = <function>;
trace:   extendDerivation = <function>;
trace:   extends = <function>;
trace:   fakeHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
trace:   fakeSha256 = "0000000000000000000000000000000000000000000000000000000000000000";
trace:   fakeSha512 = "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
trace:   fetchers = {
trace:     proxyImpureEnvVars = [ <5 elements> ];
trace:   };
trace:   fileContents = <function>;
trace:   filesystem = {
trace:     haskellPathsInDir = <function>;
trace:     locateDominatingFile = <function>;
trace:   };
trace:   filter = <function>;
trace:   filterAttrs = <function>;
trace:   filterAttrsRecursive = <function>;
trace:   filterOverrides = <function>;
trace:   findFirst = <function>;
trace:   findSingle = <function>;
trace:   fix = <function>;
trace:   fix' = <function>;
trace:   fixMergeModules = <function>;
trace:   fixedPoints = {
trace:     composeExtensions = <function>;
trace:     converge = <function>;
trace:     extends = <function>;
trace:     fix = <function>;
trace:     fix' = <function>;
trace:     makeExtensible = <function>;
trace:     makeExtensibleWithCustomName = <function>;
trace:   };
trace:   fixedWidthNumber = <function>;
trace:   fixedWidthString = <function>;
trace:   fixupOptionType = <function>;
trace:   flatten = <function>;
trace:   flip = <function>;
trace:   fold = <function>;
trace:   foldArgs = <function>;
trace:   foldAttrs = <function>;
trace:   foldl = <function>;
trace:   foldl' = <function>;
trace:   foldr = <function>;
trace:   forEach = <function>;
trace:   fullDepEntry = <function>;
trace:   functionArgs = <function>;
trace:   genAttrs = <function>;
trace:   genList = <function>;
trace:   generators = {
trace:     mkKeyValueDefault = <function, args: {mkValueString?}>;
trace:     mkValueStringDefault = <function>;
trace:     toGitINI = <function>;
trace:     toINI = <function, args: {listsAsDuplicateKeys?, mkKeyValue?, mkSectionName?}>;
trace:     toJSON = <function>;
trace:     toKeyValue = <function, args: {listsAsDuplicateKeys?, mkKeyValue?}>;
trace:     toPlist = <function>;
trace:     toPretty = <function, args: {allowPrettyValues?, initialState?, multiline?, nextState?, recursionLimit?}>;
trace:     toYAML = <function>;
trace:   };
trace:   genericClosure = <function>;
trace:   getAttr = <function>;
trace:   getAttrFromPath = <function>;
trace:   getAttrs = <function>;
trace:   getBin = <function>;
trace:   getDev = <function>;
trace:   getFiles = <function>;
trace:   getLib = <function>;
trace:   getMan = <function>;
trace:   getName = <function>;
trace:   getOutput = <function>;
trace:   getValue = <function>;
trace:   getValues = <function>;
trace:   getVersion = <function>;
trace:   groupBy = <function>;
trace:   groupBy' = <function>;
trace:   hasAttr = <function>;
trace:   hasAttrByPath = <function>;
trace:   hasInfix = <function>;
trace:   hasPrefix = <function>;
trace:   hasSuffix = <function>;
trace:   head = <function>;
trace:   hiPrio = <function>;
trace:   hiPrioSet = <function>;
trace:   hydraJob = <function>;
trace:   id = <function>;
trace:   ifEnable = <function>;
trace:   imap = <function>;
trace:   imap0 = <function>;
trace:   imap1 = <function>;
trace:   importJSON = <function>;
trace:   inNixShell = false;
trace:   info = <function>;
trace:   init = <function>;
trace:   innerClosePropagation = <function>;
trace:   innerModifySumArgs = <function>;
trace:   intersectLists = <function>;
trace:   intersperse = <function>;
trace:   isAttrs = <function>;
trace:   isBool = <function>;
trace:   isDerivation = <function>;
trace:   isFunction = <function>;
trace:   isInt = <function>;
trace:   isList = <function>;
trace:   isOption = <function>;
trace:   isOptionType = <function>;
trace:   isStorePath = <function>;
trace:   isString = <function>;
trace:   isType = <function>;
trace:   kernel = {
trace:     freeform = <function>;
trace:     module = { <2 attributes> };
trace:     no = { <2 attributes> };
trace:     option = <function>;
trace:     whenHelpers = <function>;
trace:     yes = { <2 attributes> };
trace:   };
trace:   last = <function>;
trace:   lazyGenericClosure = <function, args: {operator, startSet}>;
trace:   length = <function>;
trace:   lessThan = <function>;
trace:   licenses = {
trace:     abstyles = { <4 attributes> };
trace:     afl21 = { <4 attributes> };
trace:     afl3 = { <4 attributes> };
trace:     agpl3 = { <4 attributes> };
trace:     agpl3Only = { <4 attributes> };
trace:     agpl3Plus = { <4 attributes> };
trace:     amazonsl = { <4 attributes> };
trace:     amd = { <4 attributes> };
trace:     apsl20 = { <4 attributes> };
trace:     arphicpl = { <3 attributes> };
trace:     artistic1 = { <4 attributes> };
trace:     artistic2 = { <4 attributes> };
trace:     asl20 = { <4 attributes> };
trace:     beerware = { <4 attributes> };
trace:     blueOak100 = { <4 attributes> };
trace:     boost = { <4 attributes> };
trace:     bsd0 = { <4 attributes> };
trace:     bsd2 = { <4 attributes> };
```
Note that I only limited it to 300 lines for demonstration, but the implementation can handle arbitrary big numbers.

Or alternatively, this call:
```nix
toPretty {
  recursionLimit = 2;
  nextState = line: left:
    if left == 0 then { return = null; }
    else builtins.trace line (left - 1);
  initialState = 10;
} pkgs
```
prints and evaluates only the first couple packages of `pkgs`, therefore returning within about a second:
```
trace: {
trace:   AAAAAASomeThingsFailToEvaluate = <failure>;
trace:   AMB-plugins = <derivation /nix/store/5040g6rfg8aijkxh9hnp6v454k4pnqjf-AMB-plugins-0.8.1.drv>;
trace:   ArchiSteamFarm = <derivation /nix/store/5vqny1dkca98ijd9x4asvj1g7vpa5gry-ArchiSteamFarm-4.2.4.0.drv>;
trace:   AusweisApp2 = <derivation /nix/store/h3ab3jxrnrk2a53h0cwcmmvakp45nji5-AusweisApp2-1.20.2.drv>;
trace:   CoinMP = <derivation /nix/store/xmbqnw4s2nb9wy9lsj6hv3iwkgk3vxmj-CoinMP-1.8.4.drv>;
trace:   DisnixWebService = <derivation /nix/store/f5caamhwhlhw24v40zyf80z8sdr9m0gd-DisnixWebService-0.9.drv>;
trace:   EBTKS = <derivation /nix/store/gk6xmh7cjm9qcnh9n8k7fjg3r4jdwrdp-EBTKS-2017-09-23.drv>;
trace:   EmptyEpsilon = <derivation /nix/store/asp0firfapr28jwxn91vj29da14lprz1-empty-epsilon-2020.08.07.drv>;
trace:   FIL-plugins = <derivation /nix/store/akv2ni3czd57z6pdj4yq5k8ixvls9c3i-FIL-plugins-0.3.0.drv>;
```
So this new implementation stops evaluation as soon as `return` is returned.
