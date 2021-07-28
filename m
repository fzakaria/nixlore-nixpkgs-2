From: "smaximov" <smaximov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Elixir LS is being built with incorrect OTP version when overriding elixir input
Date: Wed, 28 Jul 2021 12:58:01 +0000
Message-ID: <131815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131815
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My goal is to use specific Erlang/Elixir versions per project. I also want to expose an Elixir LS executable built with the exactly the same versions of Erlang/Elixir. To achieve that I use a `flake.nix` file (see below) to provide a dev shell in which I override the `elixir` input passed to `elixir_ls`.

But when starting Elixir LS it fails with "This BEAM file was compiled for a later version of the run-time system than 23".

### Setup

Consider this flake file that installs Elixir 1.11 with OTP 23.

`flake.nix`:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages."${system}";

        erlang = pkgs.erlangR23.override {
          enableHipe = false;
        };

        elixir = (pkgs.beam.packagesWith erlang).elixir_1_11;

        elixir-ls = pkgs.elixir_ls.override {
          inherit elixir;
        };
      in {
        devShell = pkgs.mkShell {
          name = "my_project";

          buildInputs = [
            elixir
            elixir-ls
            erlang
          ];

          ERL_AFLAGS = "-kernel shell_history enabled";
          TERM = "xterm-256color";
        };
      }
    );
}
```
`flake.lock` (click here to expand):
```json
{
  "nodes": {
    "flake-utils": {
      "locked": {
        "lastModified": 1623875721,
        "narHash": "sha256-A8BU7bjS5GirpAUv4QA+QnJ4CceLHkcXdRp4xITDB0s=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "f7e004a55b120c02ecb6219596820fcd32ca8772",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1627473745,
        "narHash": "sha256-FGOa0cMWHDLb61orqZCIBbiucvdBO34aU4lcsJda+yY=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "20329b8934a9d7209b0993d2b02b53b88f227e1a",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
Elixir/OTP versions:
```console
$ elixir --version
Erlang/OTP 23 [erts-11.2.2.4] [source] [64-bit] [smp:12:12] [ds:12:12:10] [async-threads:1] [hipe]

Elixir 1.11.4 (compiled with Erlang/OTP 23)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enter the dev shell (I'm using [nix-direnv](https://github.com/nix-community/nix-direnv))
2. Start Elixir LS: `elixir-ls`.

### Expected behavior

Elixir LS starts without errors.

### Actual behavior

Elixir LS fails at startup with the following error:
```console
$ elixir-ls                                                                                                                                                                                                                                                                  
15:52:53.829 [error] beam/beam_load.c(1886): Error loading module 'Elixir.ElixirLS.LanguageServer.CLI':
  This BEAM file was compiled for a later version of the run-time system than 23.
  To fix this, please recompile this module with an 23 compiler.
  (Use of opcode 172; this emulator supports only up to 170.)



15:52:53.841 [error] beam/beam_load.c(1886): Error loading module 'Elixir.ElixirLS.LanguageServer.CLI':
  This BEAM file was compiled for a later version of the run-time system than 23.
  To fix this, please recompile this module with an 23 compiler.
  (Use of opcode 172; this emulator supports only up to 170.)



15:52:53.829 [error] Loading of /nix/store/0p4xzjkq2mx1pvdlbfx0f95wgn8i1lpw-elixir-ls-0.7.0/lib/language_server-0.7.0.ez/language_server-0.7.0/ebin/Elixir.ElixirLS.LanguageServer.CLI.beam failed: :badfile


15:52:53.841 [error] Loading of /nix/store/0p4xzjkq2mx1pvdlbfx0f95wgn8i1lpw-elixir-ls-0.7.0/lib/language_server-0.7.0.ez/language_server-0.7.0/ebin/Elixir.ElixirLS.LanguageServer.CLI.beam failed: :badfile

** (UndefinedFunctionError) function ElixirLS.LanguageServer.CLI.main/0 is undefined (module ElixirLS.LanguageServer.CLI is not available)
    ElixirLS.LanguageServer.CLI.main()
    (stdlib 3.14.2.2) erl_eval.erl:680: :erl_eval.do_apply/6
    (elixir 1.11.4) lib/code.ex:341: Code.eval_string_with_error_handling/3
```
### Notify maintainers

@happysalada, @hauleth (I hope you guys don't mind me pinging you 😶).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                        
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 2 paths will be fetched (0.32 MiB download, 1.90 MiB unpacked):
  /nix/store/srkvq2wfgnsd5l0xnmrc752kg1ghi36q-bash-interactive-4.4-p23-doc
  /nix/store/xv2y0pbqcsi915r30cdqmg2zj9pxlx2f-bash-interactive-4.4-p23-dev
copying path '/nix/store/srkvq2wfgnsd5l0xnmrc752kg1ghi36q-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/xv2y0pbqcsi915r30cdqmg2zj9pxlx2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(S.Maksimov): `"nixpkgs-21.11pre304227.ecaf3da9340"`
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/S.Maksimov/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131815
