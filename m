From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gomod2nix: init at 1.5.0
Date: Thu, 25 Aug 2022 08:28:09 +0000
Message-ID: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
In-Reply-To: <188272@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272/commits/be8355f54153cd3bcdab34c8a07f91ce27ddfb6a
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/gomod2nix/default.nix   | 435 ++++++++++++++++++
 pkgs/build-support/go/gomod2nix/fetch.sh      |  13 +
 .../go/gomod2nix/install/install.go           |  59 +++
 pkgs/build-support/go/gomod2nix/parser.nix    | 173 +++++++
 .../go/gomod2nix/symlink/symlink.go           | 109 +++++
 pkgs/development/tools/gomod2nix/default.nix  |  42 ++
 .../tools/gomod2nix/gomod2nix.toml            |  37 ++
 pkgs/development/tools/gomod2nix/update.sh    |  21 +
 pkgs/top-level/all-packages.nix               |   4 +
 9 files changed, 893 insertions(+)
 create mode 100644 pkgs/build-support/go/gomod2nix/default.nix
 create mode 100644 pkgs/build-support/go/gomod2nix/fetch.sh
 create mode 100644 pkgs/build-support/go/gomod2nix/install/install.go
 create mode 100644 pkgs/build-support/go/gomod2nix/parser.nix
 create mode 100644 pkgs/build-support/go/gomod2nix/symlink/symlink.go
 create mode 100644 pkgs/development/tools/gomod2nix/default.nix
 create mode 100644 pkgs/development/tools/gomod2nix/gomod2nix.toml
 create mode 100755 pkgs/development/tools/gomod2nix/update.sh

diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
new file mode 100644
index 000000000000..7dd69ed80438
--- /dev/null
+++ b/pkgs/build-support/go/gomod2nix/default.nix
@@ -0,0 +1,435 @@
+{ stdenv
+, stdenvNoCC
+, runCommand
+, buildEnv
+, lib
+, fetchgit
+, jq
+, cacert
+, pkgs
+, pkgsBuildBuild
+, runtimeShell
+, writeScript
+, gomod2nix
+}:
+let
+
+  inherit (builtins) substring toJSON hasAttr trace split readFile elemAt;
+  inherit (lib)
+    concatStringsSep replaceStrings removePrefix optionalString pathExists
+    optional concatMapStrings fetchers filterAttrs mapAttrs mapAttrsToList
+    warnIf optionalAttrs platforms
+    ;
+
+  parseGoMod = import ./parser.nix;
+
+  # Internal only build-time attributes
+  internal =
+    let
+      mkInternalPkg = name: src: pkgsBuildBuild.runCommand "gomod2nix-${name}"
+        {
+          inherit (pkgsBuildBuild.go) GOOS GOARCH;
+          nativeBuildInputs = [ pkgsBuildBuild.go ];
+        } ''
+        export HOME=$(mktemp -d)
+        go build -o $out ${src}
+      '';
+    in
+    {
+
+      # Create a symlink tree of vendored sources
+      symlink = mkInternalPkg "symlink" ./symlink/symlink.go;
+
+      # Install development dependencies from tools.go
+      install = mkInternalPkg "symlink" ./install/install.go;
+
+    };
+
+  fetchGoModule =
+    { hash
+    , goPackagePath
+    , version
+    , go
+    }:
+    stdenvNoCC.mkDerivation {
+      name = "${baseNameOf goPackagePath}_${version}";
+      builder = ./fetch.sh;
+      inherit goPackagePath version;
+      nativeBuildInputs = [
+        go
+        jq
+        cacert
+      ];
+      outputHashMode = "recursive";
+      outputHashAlgo = null;
+      outputHash = hash;
+      impureEnvVars = fetchers.proxyImpureEnvVars ++ [ "GOPROXY" ];
+    };
+
+  mkVendorEnv =
+    { go
+    , modulesStruct
+    , localReplaceCommands ? [ ]
+    , defaultPackage ? ""
+    , goMod
+    , pwd
+    }:
+    let
+      localReplaceCommands =
+        let
+          localReplaceAttrs = filterAttrs (n: v: hasAttr "path" v) goMod.replace;
+          commands = (
+            mapAttrsToList
+              (name: value: (
+                ''
+                  mkdir -p $(dirname vendor/${name})
+                  ln -s ${pwd + "/${value.path}"} vendor/${name}
+                ''
+              ))
+              localReplaceAttrs);
+        in
+        if goMod != null then commands else [ ];
+
+      sources = mapAttrs
+        (goPackagePath: meta: fetchGoModule {
+          goPackagePath = meta.replaced or goPackagePath;
+          inherit (meta) version hash;
+          inherit go;
+        })
+        modulesStruct.mod;
+    in
+    runCommand "vendor-env"
+      {
+        nativeBuildInputs = [ go ];
+        json = toJSON (filterAttrs (n: _: n != defaultPackage) modulesStruct.mod);
+
+        sources = toJSON (filterAttrs (n: _: n != defaultPackage) sources);
+
+        passthru = {
+          inherit sources;
+        };
+
+        passAsFile = [ "json" "sources" ];
+      }
+      (
+        ''
+          mkdir vendor
+
+          export GOCACHE=$TMPDIR/go-cache
+          export GOPATH="$TMPDIR/go"
+
+          ${internal.symlink}
+          ${concatStringsSep "\n" localReplaceCommands}
+
+          mv vendor $out
+        ''
+      );
+
+  # Return a Go attribute and error out if the Go version is older than was specified in go.mod.
+  selectGo = attrs: goMod: attrs.go or (if goMod == null then pkgs.go else
+  (
+    let
+      goVersion = goMod.go;
+      goAttrs = lib.reverseList (builtins.filter
+        (
+          attr: lib.hasPrefix "go_" attr && lib.versionAtLeast pkgs.${attr}.version goVersion
+        )
+        (lib.attrNames pkgs));
+      goAttr = elemAt goAttrs 0;
+    in
+    (
+      if goAttrs != [ ]
+      then pkgs.${goAttr}
+      else throw "go.mod specified Go version ${goVersion}, but no compatible Go attribute could be found."
+    )
+  ));
+
+  # Strip extra data that Go adds to versions, and fall back to a version based on the date if it's a placeholder value.
+  # This is data that Nix can't handle in the version attribute.
+  stripVersion = version:
+    let
+      parts = elemAt (split "(\\+|-)" (removePrefix "v" version));
+      v = parts 0;
+      d = parts 2;
+    in
+    if v != "0.0.0" then v else "unstable-" + (concatStringsSep "-" [
+      (substring 0 4 d)
+      (substring 4 2 d)
+      (substring 6 2 d)
+    ]);
+
+  mkGoEnv =
+    { pwd
+    }@attrs:
+    let
+      goMod = parseGoMod (readFile "${toString pwd}/go.mod");
+      modulesStruct = fromTOML (readFile "${toString pwd}/gomod2nix.toml");
+
+      go = selectGo attrs goMod;
+
+      vendorEnv = mkVendorEnv {
+        inherit go modulesStruct pwd goMod;
+      };
+
+    in
+    stdenv.mkDerivation (removeAttrs attrs [ "pwd" ] // {
+      name = "${baseNameOf goMod.module}-env";
+
+      dontUnpack = true;
+      dontConfigure = true;
+      dontInstall = true;
+
+      CGO_ENABLED = attrs.CGO_ENABLED or go.CGO_ENABLED;
+
+      propagatedBuildInputs = [ go ];
+
+      GO_NO_VENDOR_CHECKS = "1";
+
+      GO111MODULE = "on";
+      GOFLAGS = "-mod=vendor";
+
+      preferLocalBuild = true;
+
+      buildPhase = ''
+        mkdir $out
+
+        export GOCACHE=$TMPDIR/go-cache
+        export GOPATH="$out"
+        export GOSUMDB=off
+        export GOPROXY=off
+
+      '' + optionalString (pathExists (pwd + "/tools.go")) ''
+        mkdir source
+        cp ${pwd + "/go.mod"} source/go.mod
+        cp ${pwd + "/go.sum"} source/go.sum
+        cp ${pwd + "/tools.go"} source/tools.go
+        cd source
+        cp -rL ${vendorEnv} vendor
+
+        ${internal.install}
+      '';
+    });
+
+  buildGoApplication =
+    { modules ? pwd + "/gomod2nix.toml"
+    , src ? pwd
+    , pwd ? null
+    , nativeBuildInputs ? [ ]
+    , allowGoReference ? false
+    , meta ? { }
+    , passthru ? { }
+    , tags ? [ ]
+    , ldflags ? [ ]
+
+      # needed for buildFlags{,Array} warning
+    , buildFlags ? ""
+    , buildFlagsArray ? ""
+
+    , ...
+    }@attrs:
+    let
+      modulesStruct = if modules == null then { } else fromTOML (readFile modules);
+
+      goModPath = "${toString pwd}/go.mod";
+
+      goMod =
+        if pwd != null && pathExists goModPath
+        then parseGoMod (readFile goModPath)
+        else null;
+
+      go = selectGo attrs goMod;
+
+      defaultPackage = modulesStruct.goPackagePath or "";
+
+      vendorEnv = mkVendorEnv {
+        inherit go modulesStruct defaultPackage goMod pwd;
+      };
+
+      pname = attrs.pname or baseNameOf defaultPackage;
+
+    in
+    warnIf (buildFlags != "" || buildFlagsArray != "")
+      "Use the `ldflags` and/or `tags` attributes instead of `buildFlags`/`buildFlagsArray`"
+      stdenv.mkDerivation
+      (optionalAttrs (defaultPackage != "")
+        {
+          inherit pname;
+          version = stripVersion (modulesStruct.mod.${defaultPackage}).version;
+          src = vendorEnv.passthru.sources.${defaultPackage};
+        } // optionalAttrs (hasAttr "subPackages" modulesStruct) {
+        subPackages = modulesStruct.subPackages;
+      } // attrs // {
+        nativeBuildInputs = [ go ] ++ nativeBuildInputs;
+
+        inherit (go) GOOS GOARCH;
+
+        GO_NO_VENDOR_CHECKS = "1";
+        CGO_ENABLED = attrs.CGO_ENABLED or go.CGO_ENABLED;
+
+        GO111MODULE = "on";
+        GOFLAGS = [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
+
+        configurePhase = attrs.configurePhase or ''
+          runHook preConfigure
+
+          export GOCACHE=$TMPDIR/go-cache
+          export GOPATH="$TMPDIR/go"
+          export GOSUMDB=off
+          export GOPROXY=off
+          cd "$modRoot"
+
+          ${optionalString (modulesStruct != { }) ''
+            if [ -n "${vendorEnv}" ]; then
+              rm -rf vendor
+              cp -rL ${vendorEnv} vendor
+            fi
+          ''}
+
+          runHook postConfigure
+        '';
+
+        buildPhase = attrs.buildPhase or ''
+          runHook preBuild
+
+          exclude='\(/_\|examples\|Godeps\|testdata'
+          if [[ -n "$excludedPackages" ]]; then
+            IFS=' ' read -r -a excludedArr <<<$excludedPackages
+            printf -v excludedAlternates '%s\\|' "''${excludedArr[@]}"
+            excludedAlternates=''${excludedAlternates%\\|} # drop final \| added by printf
+            exclude+='\|'"$excludedAlternates"
+          fi
+          exclude+='\)'
+
+          buildGoDir() {
+            local cmd="$1" dir="$2"
+
+            . $TMPDIR/buildFlagsArray
+
+            declare -a flags
+            flags+=($buildFlags "''${buildFlagsArray[@]}")
+            flags+=(''${tags:+-tags=${lib.concatStringsSep "," tags}})
+            flags+=(''${ldflags:+-ldflags="$ldflags"})
+            flags+=("-v" "-p" "$NIX_BUILD_CORES")
+
+            if [ "$cmd" = "test" ]; then
+              flags+=(-vet=off)
+              flags+=($checkFlags)
+            fi
+
+            local OUT
+            if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
+              if echo "$OUT" | grep -qE 'imports .*?: no Go files in'; then
+                echo "$OUT" >&2
+                return 1
+              fi
+              if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
+                echo "$OUT" >&2
+                return 1
+              fi
+            fi
+            if [ -n "$OUT" ]; then
+              echo "$OUT" >&2
+            fi
+            return 0
+          }
+
+          getGoDirs() {
+            local type;
+            type="$1"
+            if [ -n "$subPackages" ]; then
+              echo "$subPackages" | sed "s,\(^\| \),\1./,g"
+            else
+              find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
+            fi
+          }
+
+          if (( "''${NIX_DEBUG:-0}" >= 1 )); then
+            buildFlagsArray+=(-x)
+          fi
+
+          if [ ''${#buildFlagsArray[@]} -ne 0 ]; then
+            declare -p buildFlagsArray > $TMPDIR/buildFlagsArray
+          else
+            touch $TMPDIR/buildFlagsArray
+          fi
+          if [ -z "$enableParallelBuilding" ]; then
+              export NIX_BUILD_CORES=1
+          fi
+          for pkg in $(getGoDirs ""); do
+            echo "Building subPackage $pkg"
+            buildGoDir install "$pkg"
+          done
+        '' + optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+          # normalize cross-compiled builds w.r.t. native builds
+          (
+            dir=$GOPATH/bin/${go.GOOS}_${go.GOARCH}
+            if [[ -n "$(shopt -s nullglob; echo $dir/*)" ]]; then
+              mv $dir/* $dir/..
+            fi
+            if [[ -d $dir ]]; then
+              rmdir $dir
+            fi
+          )
+        '' + ''
+          runHook postBuild
+        '';
+
+        doCheck = attrs.doCheck or true;
+        checkPhase = attrs.checkPhase or ''
+          runHook preCheck
+
+          # We do not set trimpath for tests, in case they reference test assets
+          export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+          for pkg in $(getGoDirs test); do
+            buildGoDir test "$pkg"
+          done
+
+          runHook postCheck
+        '';
+
+        installPhase = attrs.installPhase or ''
+          runHook preInstall
+
+          mkdir -p $out
+          dir="$GOPATH/bin"
+          [ -e "$dir" ] && cp -r $dir $out
+
+          runHook postInstall
+        '';
+
+        strictDeps = true;
+
+        disallowedReferences = optional (!allowGoReference) go;
+
+        passthru = {
+          inherit go vendorEnv;
+        } // optionalAttrs (hasAttr "goPackagePath" modulesStruct) {
+
+          updateScript =
+            let
+              generatorArgs =
+                if hasAttr "subPackages" modulesStruct
+                then
+                  concatStringsSep " "
+                    (
+                      map (subPackage: modulesStruct.goPackagePath + "/" + subPackage) modulesStruct.subPackages
+                    )
+                else modulesStruct.goPackagePath;
+
+            in
+            writeScript "${pname}-updater" ''
+              #!${runtimeShell}
+              ${optionalString (pwd != null) "cd ${toString pwd}"}
+              exec ${gomod2nix}/bin/gomod2nix generate ${generatorArgs}
+            '';
+
+        } // passthru;
+
+        meta = { platforms = go.meta.platforms or platforms.all; } // meta;
+      });
+
+in
+{
+  inherit buildGoApplication mkGoEnv;
+}
diff --git a/pkgs/build-support/go/gomod2nix/fetch.sh b/pkgs/build-support/go/gomod2nix/fetch.sh
new file mode 100644
index 000000000000..8c6bdb37d9a1
--- /dev/null
+++ b/pkgs/build-support/go/gomod2nix/fetch.sh
@@ -0,0 +1,13 @@
+source $stdenv/setup
+
+export HOME=$(mktemp -d)
+
+# Call once first outside of subshell for better error reporting
+go mod download "$goPackagePath@$version"
+
+dir=$(go mod download --json "$goPackagePath@$version" | jq -r .Dir)
+
+chmod -R +w $dir
+find $dir -iname ".ds_store" | xargs -r rm -rf
+
+cp -r $dir $out
diff --git a/pkgs/build-support/go/gomod2nix/install/install.go b/pkgs/build-support/go/gomod2nix/install/install.go
new file mode 100644
index 000000000000..6ba7a0ed90a5
--- /dev/null
+++ b/pkgs/build-support/go/gomod2nix/install/install.go
@@ -0,0 +1,59 @@
+package main
+
+import (
+	"fmt"
+	"go/parser"
+	"go/token"
+	"io"
+	"os"
+	"os/exec"
+	"strconv"
+)
+
+const filename = "tools.go"
+
+func main() {
+	fset := token.NewFileSet()
+
+	var src []byte
+	{
+		f, err := os.Open(filename)
+		if err != nil {
+			panic(err)
+		}
+
+		src, err = io.ReadAll(f)
+		if err != nil {
+			panic(err)
+		}
+	}
+
+	f, err := parser.ParseFile(fset, filename, src, parser.ImportsOnly)
+	if err != nil {
+		fmt.Println(err)
+		return
+	}
+
+	for _, s := range f.Imports {
+		path, err := strconv.Unquote(s.Path.Value)
+		if err != nil {
+			panic(err)
+		}
+
+		cmd := exec.Command("go", "install", path)
+		cmd.Stdout = os.Stdout
+		cmd.Stderr = os.Stderr
+
+		fmt.Printf("Executing '%s'\n", cmd)
+
+		err = cmd.Start()
+		if err != nil {
+			panic(err)
+		}
+
+		err = cmd.Wait()
+		if err != nil {
+			panic(err)
+		}
+	}
+}
diff --git a/pkgs/build-support/go/gomod2nix/parser.nix b/pkgs/build-support/go/gomod2nix/parser.nix
new file mode 100644
index 000000000000..452948baa355
--- /dev/null
+++ b/pkgs/build-support/go/gomod2nix/parser.nix
@@ -0,0 +1,173 @@
+# Parse go.mod in Nix
+# Returns a Nix structure with the contents of the go.mod passed in
+# in normalised form.
+
+let
+  inherit (builtins) elemAt mapAttrs split foldl' match filter typeOf hasAttr length;
+
+  # Strip lines with comments & other junk
+  stripStr = s: elemAt (split "^ *" (elemAt (split " *$" s) 0)) 2;
+  stripLines = initialLines: foldl' (acc: f: f acc) initialLines [
+    # Strip comments
+    (lines: map
+      (l: stripStr (elemAt (splitString "//" l) 0))
+      lines)
+
+    # Strip leading tabs characters
+    (lines: map (l: elemAt (match "(\t)?(.*)" l) 1) lines)
+
+    # Filter empty lines
+    (filter (l: l != ""))
+  ];
+
+  # Parse lines into a structure
+  parseLines = lines: (foldl'
+    (acc: l:
+      let
+        m = match "([^ )]*) *(.*)" l; # Match the current line
+        directive = elemAt m 0; # The directive (replace, require & so on)
+        rest = elemAt m 1; # The rest of the current line
+
+        # Maintain parser state (inside parens or not)
+        inDirective =
+          if rest == "(" then directive
+          else if rest == ")" then null
+          else acc.inDirective
+        ;
+
+      in
+      {
+        data = (acc.data // (
+          # If a we're in a directive and it's closing, no-op
+          if directive == "" && rest == ")" then { }
+
+          # If a directive is opening create the directive attrset
+          else if inDirective != null && rest == "(" && ! hasAttr inDirective acc.data then {
+            ${inDirective} = { };
+          }
+
+          # If we're closing any paren, no-op
+          else if rest == "(" || rest == ")" then { }
+
+          # If we're in a directive that has rest data assign it to the directive in the output
+          else if inDirective != null then {
+            ${inDirective} = acc.data.${inDirective} // { ${directive} = rest; };
+          }
+
+          # Replace directive has unique structure and needs special casing
+          else if directive == "replace" then
+            (
+              let
+                # Split `foo => bar` into segments
+                segments = split " => " rest;
+                getSegment = elemAt segments;
+              in
+              assert length segments == 3; {
+                # Assert well formed
+                replace = acc.data.replace // {
+                  # Structure segments into attrset
+                  ${getSegment 0} = "=> ${getSegment 2}";
+                };
+              }
+            )
+
+          # The default operation is to just assign the value
+          else {
+            ${directive} = rest;
+          }
+        )
+        );
+        inherit inDirective;
+      })
+    {
+      # Default foldl' state
+      inDirective = null;
+      # The actual return data we're interested in (default empty structure)
+      data = {
+        require = { };
+        replace = { };
+        exclude = { };
+      };
+    }
+    lines
+  ).data;
+
+  # Normalise directives no matter what syntax produced them
+  # meaning that:
+  # replace github.com/nix-community/trustix/packages/go-lib => ../go-lib
+  #
+  # and:
+  # replace (
+  #     github.com/nix-community/trustix/packages/go-lib => ../go-lib
+  # )
+  #
+  # gets the same structural representation.
+  #
+  # Addtionally this will create directives that are entirely missing from go.mod
+  # as an empty attrset so it's output is more consistent.
+  normaliseDirectives = data: (
+    let
+      normaliseString = s:
+        let
+          m = builtins.match "([^ ]+) (.+)" s;
+        in
+        {
+          ${elemAt m 0} = elemAt m 1;
+        };
+      require = data.require or { };
+      replace = data.replace or { };
+      exclude = data.exclude or { };
+    in
+    data // {
+      require =
+        if typeOf require == "string" then normaliseString require
+        else require;
+      replace =
+        if typeOf replace == "string" then normaliseString replace
+        else replace;
+    }
+  );
+
+  # Parse versions and dates from go.mod version string
+  parseVersion = ver:
+    let
+      m = elemAt (match "([^-]+)-?([^-]*)-?([^-]*)" ver);
+      v = elemAt (match "([^+]+)\\+?(.*)" (m 0));
+    in
+    {
+      version = v 0;
+      versionSuffix = v 1;
+      date = m 1;
+      rev = m 2;
+    };
+
+  # Parse package paths & versions from replace directives
+  parseReplace = data: (
+    data // {
+      replace =
+        mapAttrs
+          (_: v:
+            let
+              m = match "=> ([^ ]+) (.+)" v;
+              m2 = match "=> ([^ ]+)" v;
+            in
+            if m != null then {
+              goPackagePath = elemAt m 0;
+              version = elemAt m 1;
+            } else {
+              path = elemAt m2 0;
+            })
+          data.replace;
+    }
+  );
+
+  splitString = sep: s: filter (t: t != [ ]) (split sep s);
+
+in
+contents:
+foldl' (acc: f: f acc) (splitString "\n" contents) [
+  stripLines
+  parseLines
+  normaliseDirectives
+  parseReplace
+]
diff --git a/pkgs/build-support/go/gomod2nix/symlink/symlink.go b/pkgs/build-support/go/gomod2nix/symlink/symlink.go
new file mode 100644
index 000000000000..e5ee0cd213c6
--- /dev/null
+++ b/pkgs/build-support/go/gomod2nix/symlink/symlink.go
@@ -0,0 +1,109 @@
+package main
+
+import (
+	"encoding/json"
+	"fmt"
+	"os"
+	"path/filepath"
+	"sort"
+)
+
+type Package struct {
+	GoPackagePath string `json:"-"`
+	Version       string `json:"version"`
+	Hash          string `json:"hash"`
+	ReplacedPath  string `json:"replaced,omitempty"`
+}
+
+type Sources map[string]string
+
+func populateStruct(path string, data interface{}) {
+	pathVal := os.Getenv(path)
+	if len(path) == 0 {
+		panic(fmt.Sprintf("env var '%s' was unset", path))
+	}
+	path = pathVal
+
+	b, err := os.ReadFile(path)
+	if err != nil {
+		panic(err)
+	}
+
+	err = json.Unmarshal(b, &data)
+	if err != nil {
+		panic(err)
+	}
+}
+
+func main() {
+	sources := make(Sources)
+	pkgs := make(map[string]*Package)
+
+	populateStruct("sourcesPath", &sources)
+
+	populateStruct("jsonPath", &pkgs)
+
+	keys := make([]string, 0, len(pkgs))
+	for key := range pkgs {
+		keys = append(keys, key)
+	}
+	sort.Strings(keys)
+
+	makeSymlinks(keys, sources)
+}
+
+func makeSymlinks(keys []string, sources Sources) {
+	// Iterate, in reverse order
+	for i := len(keys) - 1; i >= 0; i-- {
+		key := keys[i]
+		src := sources[key]
+
+		paths := []string{key}
+
+		for _, path := range paths {
+			vendorDir := filepath.Join("vendor", filepath.Dir(path))
+			if err := os.MkdirAll(vendorDir, 0o755); err != nil {
+				panic(err)
+			}
+
+			vendorPath := filepath.Join("vendor", path)
+			if _, err := os.Stat(vendorPath); err == nil {
+				populateVendorPath(vendorPath, src)
+				continue
+			}
+
+			// If the file doesn't already exist, just create a simple symlink
+			err := os.Symlink(src, vendorPath)
+			if err != nil {
+				panic(err)
+			}
+		}
+	}
+}
+
+func populateVendorPath(vendorPath string, src string) {
+	files, err := os.ReadDir(src)
+	if err != nil {
+		panic(err)
+	}
+
+	for _, f := range files {
+		innerSrc := filepath.Join(src, f.Name())
+		dst := filepath.Join(vendorPath, f.Name())
+		if err := os.Symlink(innerSrc, dst); err != nil {
+			// assume it's an existing directory, try to link the directory content instead.
+			// TODO should we do this recursively?
+			files, err := os.ReadDir(innerSrc)
+			if err != nil {
+				panic(err)
+			}
+			for _, f := range files {
+				srcFile := filepath.Join(innerSrc, f.Name())
+				dstFile := filepath.Join(dst, f.Name())
+				if err := os.Symlink(srcFile, dstFile); err != nil {
+					fmt.Println("ignoring symlink error", srcFile, dstFile)
+				}
+			}
+		}
+	}
+}
diff --git a/pkgs/development/tools/gomod2nix/default.nix b/pkgs/development/tools/gomod2nix/default.nix
new file mode 100644
index 000000000000..b9f5da75354e
--- /dev/null
+++ b/pkgs/development/tools/gomod2nix/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, callPackage
+, go
+, lib
+, makeWrapper
+, installShellFiles
+, fetchFromGitHub
+, buildGoApplication
+, mkGoEnv
+, writeShellScript
+}:
+
+buildGoApplication {
+  pwd = ./.;
+
+  allowGoReference = true;
+
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
+
+  passthru = {
+    inherit buildGoApplication mkGoEnv;
+    updateScript = writeShellScript "gomod2nix-update" ''
+      exec ${./update.sh} ${toString ../../../../.}
+    '';
+  };
+
+  postInstall = lib.optionalString (stdenv.buildPlatform == stdenv.targetPlatform) ''
+    installShellCompletion --cmd gomod2nix \
+      --bash <($out/bin/gomod2nix completion bash) \
+      --fish <($out/bin/gomod2nix completion fish) \
+      --zsh <($out/bin/gomod2nix completion zsh)
+  '' + ''
+    wrapProgram $out/bin/gomod2nix --prefix PATH : ${lib.makeBinPath [ go ]}
+  '';
+
+  meta = {
+    description = "Convert applications using Go modules -> Nix";
+    homepage = "https://github.com/nix-community/gomod2nix";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.adisbladis ];
+  };
+}
diff --git a/pkgs/development/tools/gomod2nix/gomod2nix.toml b/pkgs/development/tools/gomod2nix/gomod2nix.toml
new file mode 100644
index 000000000000..26663696166c
--- /dev/null
+++ b/pkgs/development/tools/gomod2nix/gomod2nix.toml
@@ -0,0 +1,37 @@
+schema = 3
+goPackagePath = "github.com/nix-community/gomod2nix"
+
+[mod]
+  [mod."github.com/BurntSushi/toml"]
+    version = "v1.1.0"
+    hash = "sha256-1Mib3Aj/YhrlwA3o3x9orRRkVlYa5JRDQfNdtaUyeu0="
+  [mod."github.com/inconshreveable/mousetrap"]
+    version = "v1.0.0"
+    hash = "sha256-ogTuLrV40FwS4ueo4hh6hi1wPywOI+LyIqfNjsibwNY="
+  [mod."github.com/nix-community/go-nix"]
+    version = "v0.0.0-20220612195009-5f5614f7ca47"
+    hash = "sha256-eBPzib8STUZnDpLFpWZz+F00thbp1P/98oiEE/XWE+M="
+  [mod."github.com/nix-community/gomod2nix"]
+    version = "v1.5.0"
+    hash = "sha256-jdiCsEelo9Wc8VyaLXKV75m4oZl0bFOw2DNRVYUvbRg="
+  [mod."github.com/sirupsen/logrus"]
+    version = "v1.8.1"
+    hash = "sha256-vUIDlLXYBD74+JqdoSx+W3J6r5cOk63heo0ElsHizoM="
+  [mod."github.com/spf13/cobra"]
+    version = "v1.4.0"
+    hash = "sha256-I6j9sD61Ztcc2W/WGeWo3ggYtnGTxNxZ2EFPdtO0UEY="
+  [mod."github.com/spf13/pflag"]
+    version = "v1.0.5"
+    hash = "sha256-w9LLYzxxP74WHT4ouBspH/iQZXjuAh2WQCHsuvyEjAw="
+  [mod."golang.org/x/mod"]
+    version = "v0.5.1"
+    hash = "sha256-+r/pAtwGHJiGISV/je8ZPXCFukTTGbZ8y0p3zb8wGcs="
+  [mod."golang.org/x/sys"]
+    version = "v0.0.0-20220610221304-9f5ed59c137d"
+    hash = "sha256-/qCatdMn+M1Lbu10CK0kQtLCmYDBXtIQ1kdy2F/2hlc="
+  [mod."golang.org/x/tools"]
+    version = "v0.0.0-20210106214847-113979e3529a"
+    hash = "sha256-VdoV0LIBWehslesNW1ETJ1WmO4KsGojC2HDdNAjGzsI="
+  [mod."golang.org/x/xerrors"]
+    version = "v0.0.0-20220609144429-65e65417b02f"
+    hash = "sha256-tl8pv3oddbz2+KoIp7PFDKsxjQF8ocjPF8XPsY3sw38="
diff --git a/pkgs/development/tools/gomod2nix/update.sh b/pkgs/development/tools/gomod2nix/update.sh
new file mode 100755
index 000000000000..667537bfd6a2
--- /dev/null
+++ b/pkgs/development/tools/gomod2nix/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p gomod2nix
+set -euo pipefail
+
+nixpkgs_dir="$1"
+
+# Builder sources directory
+builder_dir=$(readlink -f "$nixpkgs_dir/pkgs/build-support/go/gomod2nix")
+
+# Regenerate gomod2nix package
+gomod2nix generate "github.com/nix-community/gomod2nix"
+
+# Get gomod2nix sources to copy builder expressions
+store_path=$(nix-build "$nixpkgs_dir" --no-out-link -A gomod2nix.src)
+
+# Clear out any existing builder expressions
+rm -rf "$builder_dir"
+cp -r --no-preserve=mode,ownership "$store_path/builder" "$builder_dir"
+
+# Test the generated build
+nix-build "$nixpkgs_dir" --no-out-link -A gomod2nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e9df668d10d..ea67173754ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22220,6 +22220,10 @@ with pkgs;
 
   go2nix = callPackage ../development/tools/go2nix { };
 
+  gomod2nix = callPackage ../development/tools/gomod2nix {
+    inherit (callPackage ../build-support/go/gomod2nix { }) buildGoApplication mkGoEnv;
+  };
+
   leaps = callPackage ../development/tools/leaps { };
 
   vgo2nix = callPackage ../development/tools/vgo2nix { };
