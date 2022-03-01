From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetPackage: xbuild tool is deprecated and will be removed in future updates, use msbuild instead
Date: Tue, 01 Mar 2022 16:08:19 +0000
Message-ID: <162387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162387
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildDotnetPackage` is using deprecated `xcode` build tool, should use `msbuild` tool

### Reproduce

build [subtitleedit](https://github.com/SubtitleEdit/subtitleedit) with
```nix
/*
nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'
*/

{ lib
, fetchFromGitHub
, buildDotnetPackage
}:

buildDotnetPackage rec {
  pname = "subtitleedit";
  baseName = pname; # legacy
  version = "3.6.4";
  src = fetchFromGitHub {
    owner = "SubtitleEdit";
    repo = "subtitleedit";
    rev = version;
    sha256 = "5EW9qPSVbKRpWy2oR1zailECStWRYnzzGO6rxIRctN0=";
  };
  projectFile = "SubtitleEdit.sln";
}
```
> `building`
> `Building dotNET packages...`
>
> `>>>> xbuild tool is deprecated and will be removed in future updates, use msbuild instead <<<<`
>
> ...
>
> `The default XML namespace of the project must be the MSBuild XML namespace. If the project is authored in the MSBuild 2003 format, please add xmlns="http://schemas.microsoft.com/developer/msbuild/2003" to the <Project> element. If the project has been authored in the old 1.0 or 1.2 format, please convert it to MSBuild 2003 format.`

"xbuild tool is deprecated" is just a warning

the build crashes at the "XML namespace" error,
which is caused by the source file [subtitleedit/src/libse/LibSE.csproj](https://github.com/SubtitleEdit/subtitleedit/blob/master/src/libse/LibSE.csproj).
this error disappears when i use `msbuild`

### Workaround

in buildPhase, replace xbuild with msbuild
```nix
/*
nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'
*/

{ lib
, fetchFromGitHub
, buildDotnetPackage
, msbuild
}:

buildDotnetPackage rec {
  pname = "subtitleedit";
  baseName = pname; # legacy
  version = "3.6.4";
  src = fetchFromGitHub {
    owner = "SubtitleEdit";
    repo = "subtitleedit";
    rev = version;
    sha256 = "5EW9qPSVbKRpWy2oR1zailECStWRYnzzGO6rxIRctN0=";
  };
  projectFile = "SubtitleEdit.sln";
  buildInputs = [
    msbuild
  ];
  buildPhase = ''
    runHook preBuild
    msbuild ${projectFile} /p:Configuration=Release
    runHook postBuild
  '';
}
```
### Nixpkgs files

buildDotnetPackage = [nixpkgs/pkgs/build-support/dotnet/build-dotnet-package/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dotnet/build-dotnet-package/default.nix)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.99, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-21.11pre331460.931ab058daa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162387
