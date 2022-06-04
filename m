From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: mark dotnet unbroken on Darwin
Date: Sat, 04 Jun 2022 01:22:57 +0000
Message-ID: <176000.c1146488579@nixpkgs.nixlore.dev>
In-Reply-To: <176000@nixpkgs.nixlore.dev>
References: <176000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176000#issuecomment-1146488579
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this while experimenting with getting local workloads working. Building .NET 6 is failing for me on aarch64-darwin.

```
$ NIXPKGS_ALLOW_BROKEN=1 nix build --impure nixpkgs#dotnetCorePackages.sdk_6_0 --rebuild
$ nix log /nix/store/3whrngvqxi4cm7wwdvpd171lxrga8z5b-dotnet-sdk-6.0.300.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/pmpb4prmzas1d93fzbs0vv134jngbl9y-dotnet-sdk-6.0.300-osx-arm64.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1654305489 of file ./.sandbox.sb
warning: file ./.sandbox.sb may be generated; SOURCE_DATE_EPOCH may be non-deterministic
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
rewriting symlink /nix/store/viqfgfxwdgcd4mlm9w7faj97bca1mapw-dotnet-sdk-6.0.300/bin/dotnet to be relative to /nix/store/viqfgfxwdgcd4mlm9w7faj97bca1mapw-dotnet-sdk-6.0.300
strip is /nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/viqfgfxwdgcd4mlm9w7faj97bca1mapw-dotnet-sdk-6.0.300/bin 
patching script interpreter paths in /nix/store/viqfgfxwdgcd4mlm9w7faj97bca1mapw-dotnet-sdk-6.0.300
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
Could not load ICU data. UErrorCode: 2
/nix/store/3zqj93rzxlff2945pn58wwdd6g5v655q-stdenv-darwin/setup: line 1381:  3737 Abort trap: 6           $out/bin/dotnet --info
```
