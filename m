From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter.mkFlutterApp build failure due to missing files; and non-fatal error due to missing pcre2 dependency
Date: Sat, 17 Dec 2022 05:35:00 +0000
Message-ID: <206485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206485
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

First, set up a flake to build a sample project:
```sh
nix shell nixpkgs#flutter -c flutter create nixpkgs_flutter_test
cd nixpkgs_flutter_test
git init
git -A .
cat <<EOF > flake.nix
{
  inputs.flake-utils.url = "github:numtide/flake-utils/v1.0.0";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = import nixpkgs { inherit system; };
      in
      {
        packages = flake-utils.lib.flattenTree {
          my-flutter-app = pkgs.flutter.mkFlutterApp {
            pname = "my-flutter-app";
            version = "0.1.0";
            src = pkgs.lib.cleanSource ./.;

            flutterExtraFetchCommands = ''
		  # Comment the following command to reproduce build failure due to missing files
              	  # https://github.com/dart-lang/sdk/issues/48272
              	  touch .packages .flutter-plugins .flutter-plugins-dependencies
              	'';

            # If the build fails due to hash mismatch, change this to whatever is printed
            vendorHash = "sha256-907sK50I5q396bIMTsM0YlB3Xb3tRPX4O10NumsvTBE=";
          };
        };
      });
}
EOF
git add flake.nix
```
Comment out the `touch` line above, and then run `nix build '.#my-flutter-app'` to get a build failure relating to the files on that line.

Lastly, ensure that the `touch` line is **not** commented, and then run `nix build '.#my-flutter-app'`. This should expectedly fail due to a hash mismatch. Edit the `vendorHash` in `flake.nix` with the one reported in the build failure, and then try building again. This time, the build should print out errors indicating that pkg-config cannot find libpcre2, but the errors will not be fatal.

### Build log

First failure:
```plain
my-flutter-app> unpacking sources
my-flutter-app> unpacking source archive /nix/store/9dfa1sf54lp11ql5sjvmhx8w2mbxbm7x-source
my-flutter-app> source root is source
my-flutter-app> patching sources
my-flutter-app> configuring
my-flutter-app> no configure script, doing nothing
my-flutter-app> installing
my-flutter-app> Setting "enable-linux-desktop" value to "true".
my-flutter-app> You may need to restart any open editors for them to read new settings.
my-flutter-app> Downloading Material fonts...                                      860ms
my-flutter-app> Downloading Gradle Wrapper...                                       73ms
my-flutter-app> Downloading package sky_engine...                                  331ms
my-flutter-app> Downloading flutter_patched_sdk tools...                         2,389ms
my-flutter-app> Downloading flutter_patched_sdk_product tools...                   881ms
my-flutter-app> Downloading linux-x64 tools...                                   2,846ms
my-flutter-app> Downloading linux-x64/font-subset tools...                       1,381ms
my-flutter-app> Running "flutter pub get" in source...                              4.9s
my-flutter-app> Downloading linux-x64/linux-x64-flutter-gtk tools...                6.5s
my-flutter-app> Downloading linux-x64-profile/linux-x64-flutter-gtk tools...      1,953ms
my-flutter-app> Downloading linux-x64-release/linux-x64-flutter-gtk tools...        992ms
my-flutter-app> 💪 Building with sound null safety 💪
my-flutter-app> Building Linux application...                                           
my-flutter-app> CMake is required for Linux development.
my-flutter-app> It is likely available from your distribution (e.g.: apt install cmake), or can be downloaded from https://cmake.org/download/
my-flutter-app> mv: cannot stat '.flutter-plugins': No such file or directory
my-flutter-app> mv: cannot stat '.flutter-plugins-dependencies': No such file or directory
my-flutter-app> mv: cannot stat '.packages': No such file or directory
```
pcre2 errors: https://gist.github.com/Technius/b435be62de49a354bbc58469ebe212c1

### Additional context

The `touch` command as shown above is a workaround for the failing `mv` commands.

The pcre2 errors can be fixed by adding `pcre2` to the `buildInputs` here: https://github.com/NixOS/nixpkgs/blob/067bfc6c90a301572cec7da48f09c447a9a8eae0/pkgs/build-support/flutter/default.nix#L165

### Notify maintainers

@babariviere
@ericdallo
@h7x4
@mkg20001

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 22.11 (Raccoon), 22.11.968.9d692a724e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206485
