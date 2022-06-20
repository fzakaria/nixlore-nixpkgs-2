From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: FsAutoComplete
Date: Mon, 20 Jun 2022 23:46:34 +0000
Message-ID: <178386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178386
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
F# language server using Language Server Protocol.

**Metadata**

* homepage URL: https://github.com/fsharp/FsAutoComplete
* source URL: https://github.com/fsharp/FsAutoComplete
* license: asl20
* platforms: linux, darwin

I already tried to package but failed due to Paket...

```nix
with pkgs; buildDotnetModule rec {
  pname = "fsautocomplete";
  version = "0.54.0";
  src = pkgs.fetchFromGitHub {
    owner = "fsharp";
    repo = "FsAutoComplete";
    rev = "v${version}";
    sha256 = "sha256-rcLB+bdS6FigD5m799l41UNbDDC1qoJgzuqlJOOS//0=";
  };

  buildInputs = [ dotnetPackages.Paket ];
  nativeBuildInputs = [ dotnetbuildhelpers ];

  nugetDeps = ./deps.nix;
  projectFile = "FsAutoComplete.sln";
}
```

This derivation produces the following error:

```log
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/7smgnr7y3s9hc8a2cwz80dq6a2vckknd-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
Executing dotnetConfigureHook
  Determining projects to restore...
  /nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  /nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  /nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  /nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  /nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  /nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  Run "dotnet tool restore" to make the "paket" command available.
/build/source/.paket/Paket.Restore.targets(171,5): error MSB3073: The command "dotnet paket restore" exited with code 1. [/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj]
  Run "dotnet tool restore" to make the "paket" command available.
/build/source/.paket/Paket.Restore.targets(171,5): error MSB3073: The command "dotnet paket restore" exited with code 1. [/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj]
  Run "dotnet tool restore" to make the "paket" command available.
/build/source/.paket/Paket.Restore.targets(171,5): error MSB3073: The command "dotnet paket restore" exited with code 1. [/build/source/test/FsAutoComplete.Tests.Lsp/FsAutoComplete.Tests.Lsp.fsproj]
  Run "dotnet tool restore" to make the "paket" command available.
  Run "dotnet tool restore" to make the "paket" command available.
  Run "dotnet tool restore" to make the "paket" command available.
/build/source/.paket/Paket.Restore.targets(171,5): error MSB3073: The command "dotnet paket restore" exited with code 1. [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/.paket/Paket.Restore.targets(171,5): error MSB3073: The command "dotnet paket restore" exited with code 1. [/build/source/src/FsAutoComplete.BackgroundServices/FsAutoComplete.BackgroundServices.fsproj]
/build/source/.paket/Paket.Restore.targets(171,5): error MSB3073: The command "dotnet paket restore" exited with code 1. [/build/source/test/OptionAnalyzer/OptionAnalyzer.fsproj]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178386
