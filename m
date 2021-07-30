From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal broken on darwin/macOS (not just 0.32.x)
Date: Fri, 30 Jul 2021 15:20:08 +0000
Message-ID: <131268.c889964313@nixpkgs.nixlore.dev>
In-Reply-To: <131268@nixpkgs.nixlore.dev>
References: <131268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131268#issuecomment-889964313
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 131808 -p mint -p oq` yields `mint` not building, with `mint.log` (the only log under `logs`) below:

``` sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/00kfi2iw9dvr92dxidxqd6wqdw86m3mw-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
baked_file_system: checking...
kemal: checking...
radix: checking...
kilt: checking...
exception_page: checking...
admiral: checking...
dotenv: checking...
markd: checking...
Dependencies are satisfied
mkdir /private/tmp/nix-build-mint-0.14.0.drv-0/source/bin
Building: mint
crystal build -o /private/tmp/nix-build-mint-0.14.0.drv-0/source/bin/mint src/mint.cr --release --progress
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................

Finished in 1.24 seconds
2288 examples, 0 failures, 0 errors, 0 pending
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/falx4gakl6k1q64aqr4f8mvy8vfqcqaq-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvpjrs4z9r6d3573jivb3khzidz19gz0-mint-0.14.0/bin 
patching script interpreter paths in /nix/store/pvpjrs4z9r6d3573jivb3khzidz19gz0-mint-0.14.0
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
Usage:
  /nix/store/pvpjrs4z9r6d3573jivb3khzidz19gz0-mint-0.14.0/bin/mint [flags...] [arg...]

Mint

Flags:
  --env, -e       # Loads the given .env file
  --help          # Displays help for the current command.

Subcommands:
  build           # Builds the project for production
  clean           # Removes artifacts (directories) created by Mint
  compile         # Compiles the project into a single JavaScript file
  docs            # Starts the documentation server
  format          # Formats source files
  init            # Initializes a new project
  install         # Installs dependencies
  lint            # Lints the project for syntax and type errors
  loc             # Counts Lines of Code
  ls              # Language Server
  sandbox-server  # Server for compiling sandbox applications
  start           # Starts the development server
  test            # Runs the tests
  version         # Shows version
/nix/store/3yq0m0kprzf172ljfwdl6sidvf6v6j9i-stdenv-darwin/setup: line 1323: /nix/store/pvpjrs4z9r6d3573jivb3khzidz19gz0-mint-0.14.0/bin/mint.dwarf: cannot execute binary file: Exec format error

```

`nixpkgs-review pr 131808` fails when building `ameba`. All that is present is `ameba.log`, pasted below:

``` sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/inqap1yf1vq1pxvxn452kklpqipwqk5y-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
shards build --release --progress --verbose
Dependencies are satisfied
Building: ameba
crystal build -o /private/tmp/nix-build-ameba-0.14.3.drv-0/source/bin/ameba src/cli.cr --release --progress
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
crystal spec
...............................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................

Finished in 466.63 milliseconds
991 examples, 0 failures, 0 errors, 0 pending
./bin/ameba --all
Inspecting 184 files

........................................................................................................................................................................................

Finished in 248.0 milliseconds
184 inspected, 0 failures
@nix { "action": "setPhase", "phase": "installPhase" }
installing
mkdir -p /nix/store/51b8iik15c9nr1hx74ayg4haxzd1wf2i-ameba-0.14.3/bin
cp ./bin/ameba /nix/store/51b8iik15c9nr1hx74ayg4haxzd1wf2i-ameba-0.14.3/bin
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/falx4gakl6k1q64aqr4f8mvy8vfqcqaq-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/51b8iik15c9nr1hx74ayg4haxzd1wf2i-ameba-0.14.3/bin 
patching script interpreter paths in /nix/store/51b8iik15c9nr1hx74ayg4haxzd1wf2i-ameba-0.14.3
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
Usage: ameba [options] [file1 file2 ...]
    -v, --version                    Print version
    -h, --help                       Show this help
    -r, --rules                      Show all available rules
    -s, --silent                     Disable output
    -c, --config PATH                Specify a configuration file
    -f, --format FORMATTER           Choose an output formatter: progress|todo|flycheck|silent|disabled|json
    --only RULE1,RULE2,...           Run only given rules (or groups)
    --except RULE1,RULE2,...         Disable the given rules (or groups)
    --all                            Enables all available rules
    --gen-config                     Generate a configuration file acting as a TODO list
    --fail-level SEVERITY            Change the level of failure to exit. Defaults to Convention
    -e, --explain PATH:line:column   Explain an issue at a specified location
    --without-affected-code          Stop showing affected code while using a default formatter
    --no-color                       Disable colors
```
