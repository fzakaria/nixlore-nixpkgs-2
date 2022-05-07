From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: add mechanism to add meta.mainProgram
Date: Sat, 07 May 2022 01:52:07 +0000
Message-ID: <171895.patch.9207594ef2c3@nixpkgs.nixlore.dev>
In-Reply-To: <171895@nixpkgs.nixlore.dev>
References: <171895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171895/commits/9207594ef2c3c957b8dc5e1b5802c582608b106d
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and add meta.mainProgram to all packages available for x86_64-darwin and
aarch64-darwin that provide a single binary and the name of that binary
doesn't match the packages name or pname.
---
 pkgs/development/haskell-modules/default.nix  |   3 +
 .../main-program-overrides.nix                | 213 ++++++++++++++++++
 2 files changed, 216 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/main-program-overrides.nix

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 8392e751da2d..6ee43ee8463e 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -9,6 +9,7 @@
 , configurationNix ? import ./configuration-nix.nix
 , configurationArm ? import ./configuration-arm.nix
 , configurationDarwin ? import ./configuration-darwin.nix
+, mainProgramOverrides ? import ./main-program-overrides.nix
 }:
 
 let
@@ -36,6 +37,8 @@ let
     compilerConfig
     packageSetConfig
     overrides
+  ] ++ [
+    (mainProgramOverrides { inherit pkgs; })
   ]);
 
   extensible-self = makeExtensible (extends extensions haskellPackages);
diff --git a/pkgs/development/haskell-modules/main-program-overrides.nix b/pkgs/development/haskell-modules/main-program-overrides.nix
new file mode 100644
index 000000000000..68ddb80f48d4
--- /dev/null
+++ b/pkgs/development/haskell-modules/main-program-overrides.nix
@@ -0,0 +1,213 @@
+{ pkgs }:
+
+let
+  addMainPrograms = super: pkgs.lib.mapAttrs (pkgName: mainProgram:
+   super.${pkgName}.overrideAttrs (oldAttrs: {
+     meta = oldAttrs.meta // { inherit mainProgram; };
+   })
+ );
+in
+
+self: super: addMainPrograms super {
+  Ansi2Html = "ansi2html";
+  BNFC = "bnfc";
+  BiobaseFasta = "fastaextract";
+  BiobaseXNA = "SubOptDistance";
+  CPL = "cpl";
+  Chart-tests = "chart-harness";
+  CheatSheet = "cheatsheet";
+  ConClusion = "conclusion";
+  DAV = "hdav";
+  DBFunctor = "dbfunctor-example";
+  Ebnf2ps = "ebnf2ps";
+  HCL = "hangman";
+  HTF = "htfpp";
+  Monadoro = "monadoro";
+  NanoID = "nanoid";
+  PastePipe = "pastepipe";
+  PlayHangmanGame = "playHangmanGame";
+  PropLogic = "program";
+  ShellCheck = "shellcheck";
+  Shu-thing = "shu-thing";
+  SpaceInvaders = "spaceInvaders";
+  Tahin = "tahin";
+  TernaryTrees = "tdict";
+  TypingTester = "typingtester";
+  acme-cuteboy = "CuteBoy";
+  acme-cutegirl = "CuteGirl";
+  alfred-margaret = "dump-automaton";
+  apply-refact = "refactor";
+  arion-compose = "arion";
+  ascii-art-to-unicode = "aa2u";
+  batch-rename = "batch_rename";
+  benchpress = "example";
+  bittrex = "example";
+  brainfuck = "bf";
+  brainfuck-tut = "bfh";
+  buttplug-hs-core = "buttplug-example";
+  cabal-file = "cblfile";
+  cabal-install = "cabal";
+  cabal-macosx = "macosx-app";
+  cached-io = "test-cachedIO";
+  case-conversion = "case-converter";
+  case-insensitive-match = "readme-example";
+  chronos-bench = "chronos";
+  cli = "example";
+  co-log-polysemy = "play-colog-poly";
+  colorize-haskell = "hscolor";
+  commander-cli = "task-manager";
+  commonmark-cli = "commonmark";
+  concurrency-benchmarks = "makecharts";
+  concurrent-dns-cache = "main";
+  configuration-tools = "example";
+  constraints-extras = "readme";
+  context-free-art = "examples";
+  crypto-enigma = "enigma";
+  data-msgpack = "msgpack-parser";
+  dbmigrations = "moo";
+  dbus-th-introspection = "dbus-introspect-hs";
+  debian-build = "odebuild";
+  dhall-bash = "dhall-to-bash";
+  dhall-nix = "dhall-to-nix";
+  dhall-nixpkgs = "dhall-to-nixpkgs";
+  dhall-openapi = "openapi-to-dhall";
+  diagrams-braille = "brldia";
+  dialogue = "examples";
+  discord-haskell = "ping-pong";
+  distribution-opensuse = "guess-changelog";
+  edit-lenses-demo = "lens-editor";
+  eio = "readme";
+  flexible-unlit = "funlit";
+  flip-cmd = "flip";
+  free-vl = "examples";
+  glambda = "glam";
+  glsl = "optshader";
+  godot-megaparsec = "bench";
+  graph-generators = "TestGen";
+  gt-tools = "gtc";
+  hS3 = "hs3";
+  hXmixer = "hxmixer";
+  hackage-sparks = "hackagesparks";
+  haha = "rotating-lambda";
+  hakyll-favicon = "example";
+  harfbuzz-pure = "shape-text";
+  hasbolt-extras = "example";
+  haskell-gettext = "hgettext";
+  hercules-ci-api = "hercules-gen-swagger";
+  hercules-ci-cli = "hci";
+  hero-club-five-tenets = "fivetenets";
+  hinit = "hi";
+  hlibcpuid = "cpuid";
+  hmp3-ng = "hmp3";
+  hopfield-networks = "hopfield_demonstration";
+  horizontal-rule = "hr";
+  hs-popen = "ls-example-exe";
+  hsakamai = "purge";
+  hscolour = "HsColour";
+  hspec-golden = "hgold";
+  html-validator-cli = "validatehtml";
+  http-client-overrides = "example";
+  hw-json-simple-cursor = "hw-json";
+  hw-simd-cli = "hw-simd";
+  idringen = "idrin";
+  implicit-hie = "gen-hie";
+  inliterate = "inlitpp";
+  io-manager = "SimpleEchoExample";
+  isocline = "example";
+  iterm-show = "it2-show";
+  jpl-horizons-api = "jh-csv";
+  kriti-lang = "kriti";
+  lambda-calculus-interpreter = "lci";
+  language-asn1 = "dump-asn1-ast";
+  language-dickinson = "emd";
+  language-dot = "ppdot";
+  language-glsl = "glsl-pprint";
+  latex-function-tables = "example";
+  lazy-csv = "csvSelect";
+  ldgallery-compiler = "ldgallery";
+  libBF = "bf-test";
+  line-break = "linebreak";
+  log-effect = "log-example";
+  lumberjack = "example_log";
+  mbox-utility = "lsmbox";
+  memorable-bits = "membits";
+  mime-mail-ses = "send-aws";
+  monad-logger-extras = "readme";
+  network-manager-tui = "nmt";
+  nix-derivation = "pretty-derivation";
+  nix-narinfo = "pretty-narinfo";
+  open-browser = "example";
+  open-union = "example";
+  openapi3 = "example";
+  opengl-dlp-stereo = "opengl-dlp-test";
+  opentelemetry-lightstep = "eventlog-to-lightstep";
+  outsort = "SortLines";
+  pagure-cli = "pagure";
+  pandoc-stylefrommeta = "styleFromMeta";
+  pandoc-vimhl = "vimhl";
+  perceptual-hash = "phash";
+  phonetic-languages-ukrainian-array = "unconcatUkr";
+  pinboard-notes-backup = "pnbackup";
+  ply-loader = "ply2bin";
+  postgresql-migration = "migrate";
+  postgresql-orm = "pg_migrate";
+  postgresql-simple-migration = "migrate";
+  pretty-show = "ppsh";
+  pretty-terminal = "example";
+  proctest = "example-netcat-test";
+  purescheme-wai-routing-core = "simple-routing-core-exe";
+  purescript-bundle-fast = "psc-bundle-fast";
+  pwstore-cli = "pwstore";
+  pxsl-tools = "pxslcc";
+  quickcheck-script = "quickCheck";
+  quickterm = "qt-demo";
+  random-strings = "readme-example";
+  random-variates = "Gen";
+  rasterific-svg = "svgrender";
+  secure-memory = "checkpw";
+  servant-JuicyPixels = "image-conversion";
+  servant-docs = "greet-docs";
+  servant-server = "greet";
+  servant-subscriber = "subscriber-psGenerator";
+  shapes-math = "math-bench";
+  shellmet = "readme";
+  shellout = "example";
+  shelltestrunner = "shelltest";
+  shentong = "shen";
+  shift = "teleport-hask";
+  signal = "test";
+  simple-genetic-algorithm-mr = "ga-sin-example";
+  snap-templates = "snap";
+  snaplet-i18n = "demo";
+  ssv = "csvclean";
+  string-random = "hstrrand";
+  strio = "new-template-exe";
+  structured-cli = "some-cli";
+  swish = "Swish";
+  tempus-fugit = "tempus";
+  terminal-punch = "punch";
+  test-lib = "test-runner";
+  text-ldap = "parseTest";
+  threadPool = "threadpool";
+  ticket-management = "ticket-manager";
+  timeless-tutorials = "Tutorial1";
+  timeplot = "tplot";
+  timestamp-subprocess-lines = "Timestamp";
+  turni = "settimana";
+  unpacked-containers = "unpacked-set-example";
+  unusable-pkg = "unusablepkg";
+  up-grade = "up";
+  vcs-ignore = "ignore";
+  vega-view = "vegaview";
+  vk-posix-pty = "ptywrap";
+  wai-app-static = "warp";
+  wai-feature-flags = "example-app";
+  win-hp-path = "use-hppath";
+  with-utf8 = "utf8-troubleshoot";
+  wordchoice = "wrd";
+  xgboost-haskell = "xgb-agaricus";
+  xml-prettify-text = "xml-prettify";
+  yes-precure5-command = "yes";
+  yesod-bin = "yesod";
+  yet-another-logger = "example";
+}
