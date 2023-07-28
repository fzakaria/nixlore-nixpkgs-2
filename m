From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage fails to build piston
Date: Fri, 28 Jul 2023 09:50:50 +0000
Message-ID: <245849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245849
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to package [piston](https://github.com/engineer-man/piston), but it depends on [node-waitpid](https://github.com/HexF/node-waitpid) which uses node-gyp and does not have a lockfile. I managed to write a derivation for that package but i can't get it to use my derivation instead of the git dependency.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build this expression
```nix
{ stdenv
, fetchFromGitHub
, buildNpmPackage
, lib
, nodePackages
, python3
, ...
}:
let
  # This is the custom build that works
  node-waitpid = stdenv.mkDerivation {
    pname = "node-waitpid";
    version = "unstable-2021-04-26";

    src = fetchFromGitHub {
      owner = "HexF";
      repo = "node-waitpid";
      rev = "a08d116a5d993a747624fe72ff890167be8c34aa";
      sha256 = "sha256-AgzEGbQToUNoekZOCVU5fmtoE5sI2ig59J6Q+RifVXc=";
    };
    buildInputs = [ nodePackages.node-gyp python3 ];

    configurePhase = ''
      node-gyp configure
    '';
    buildPhase = ''
      node-gyp build
    '';

    installPhase = ''
      mkdir -p $out/build/Release/waitpid.node
      cp -r package.json binding.gyp lib $out/
      cp build/Release/waitpid.node $out/build/Release/waitpid.node
    '';
  };
in
  buildNpmPackage {
    pname = "piston-api";
    version = "unstable-2023-07-16";

    src = fetchFromGitHub {
      owner = "engineer-man";
      repo = "piston";
      rev = "89e0dd431d925e3842812edbb44ebf167d640715";
      sha256 = "sha256-NjhuJKNmQOfQpTRSEi6lMFNYDhbKpotye2Y2YNlkhyE=";
    };
    sourceRoot = "source/api";

    npmDepsHash = "sha256-XHSPNju/rLJWZASzPHWgY3Egzp3ysEMgeTQRAZpqsAY=";
    npmPackFlags = [ "--ignore-scripts" ];

    # this does not work
    # forceGitDeps = true;

    meta = {
      description = "A high performance general purpose code execution engine.";
      homepage = "https://github.com/engineer-man/piston";
      license = lib.licenses.mit;
      # maintainers = with lib.maintainers; [ marie ];
    };
  }
```
### Expected behavior
it builds

### Additional context
 I already asked for help on matrix where i was told to open an issue if the suggestions i've got don't work.
The suggestion was to patch package.json and package-lock.json in postPatch, but i didn't get that to work.
`forceGitDeps` also didn't work so i probably need a workaround here.

### Notify maintainers
@lilyinstarlight

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/qdrijpfqfwbcv27jyarb5zhz0536d1kr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245849
