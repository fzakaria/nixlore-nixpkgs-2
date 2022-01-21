From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: Fantomas
Date: Fri, 21 Jan 2022 01:19:53 +0000
Message-ID: <155987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155987
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
FSharp source code formatter. It's the last piece needed to use Ionide on VSCode.

---

I already tried to package it, however I'm facing an error:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/zsfnm3a90nyi3vzaj5nn1dallh2myfz6-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
  Determining projects to restore...
  Restored /build/source/src/Fantomas/Fantomas.fsproj (in 334 ms).
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Microsoft (R) Build Engine version 16.11.2+f32259642 for .NET
Copyright (C) Microsoft Corporation. All rights reserved.

/build/source/src/Fantomas/Fantomas.fsproj(43,3): error MSB4019: The imported proj>

Build FAILED.

/build/source/src/Fantomas/Fantomas.fsproj(43,3): error MSB4019: The imported proj>
    0 Warning(s)
    1 Error(s)
```

This is the code I've been trying to run:

```nix
# default.nix
buildDotnetModule rec {
  pname = "fantomas";
  version = "4.6.0";

  src = fetchFromGitHub {
    owner = "fsprojects";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-TFX5a4tgSnbPAirXaClezvC4+6uLrgVkiWk+O+TTlpw=";
  };

  projectFile = "src/Fantomas/Fantomas.fsproj";
  nugetDeps = ./deps.nix;

  meta = with lib; {
    description = "FSharp source code formatter.";
    homepage = "https://fsprojects.github.io/fantomas-tools/";
    license = licenses.asl20;
    maintainers = with maintainers; [ ratsclub ];
  };
}

---
# deps.nix
{ fetchNuGet }: [
  (fetchNuGet { pname = "FSharp.Core"; version = "5.0.0"; sha256 = "10qjk9rc950prnf7m8lndcr1qxihz4jcwzfrz8q7m5997h3zx28x"; })
  (fetchNuGet { pname = "Microsoft.NETCore.Platforms"; version = "1.1.0"; sha256 = "08vh1r12g6ykjygq5d3vq09zylgb84l63k49jc4v8faw9g93iqqm"; })
  (fetchNuGet { pname = "NETStandard.Library"; version = "2.0.3"; sha256 = "1fn9fxppfcg4jgypp2pmrpr6awl3qz1xmnri0cygpkwvyx27df1y"; })
]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155987
