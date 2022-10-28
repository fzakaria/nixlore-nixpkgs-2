From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn fails to build
Date: Fri, 28 Oct 2022 05:21:58 +0000
Message-ID: <197894.c1294472735@nixpkgs.nixlore.dev>
In-Reply-To: <197894@nixpkgs.nixlore.dev>
References: <197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197894#issuecomment-1294472735
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┌[a@sabbath] [/dev/pts/3]
└[~/projects/o]> cat flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?rev=f994293d1eb8812f032e8919e10a594567cf6ef7";
  };

  outputs = { nixpkgs, ... }: {
    packages.x86_64-linux.default = (import nixpkgs { system = "x86_64-linux"; }).omnisharp-roslyn;
  };
}
┌[a@sabbath] [/dev/pts/3]
└[~/projects/o]> nix build
┌[a@sabbath] [/dev/pts/3]
└[~/projects/o]> ls -al result/bin/OmniSharp
-r-xr-xr-x 2 root root 643 Jan  1  1970 result/bin/OmniSharp
┌[a@sabbath] [/dev/pts/3]
└[~/projects/o]> nix-shell -p omnisharp-roslyn
this derivation will be built:
  /nix/store/v090z18vxrbnk6l41hjwhgjabmjj6ydl-omnisharp-roslyn-1.38.2.drv
building '/nix/store/v090z18vxrbnk6l41hjwhgjabmjj6ydl-omnisharp-roslyn-1.38.2.drv'...
unpacking sources
unpacking source archive /nix/store/kw2m5rpnaxkdj3nd632sf38yc1bqgkrg-source
source root is source
patching sources
configuring
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/src/OmniSharp.Roslyn/OmniSharp.Roslyn.csproj : error NU1504: Duplicate 'PackageReference' items found. Remove the duplicate items or use the Update functionality to ensure a consistent restore behavior. The duplicate 'PackageReference' items are: Microsoft.CodeAnalysis.Common 4.2.0-3.22169.1, Microsoft.CodeAnalysis.Common 4.2.0-3.22169.1.
error: builder for '/nix/store/v090z18vxrbnk6l41hjwhgjabmjj6ydl-omnisharp-roslyn-1.38.2.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/kw2m5rpnaxkdj3nd632sf38yc1bqgkrg-source
       > source root is source
       > patching sources
       > configuring
       > Executing dotnetConfigureHook
       >   Determining projects to restore...
       > /build/source/src/OmniSharp.Roslyn/OmniSharp.Roslyn.csproj : error NU1504: Duplicate 'PackageReference' items found. Remove the duplicate items or use the Update functionality to ensure a consistent restore behavior. The duplicate 'PackageReference' items are: Microsoft.CodeAnalysis.Common 4.2.0-3.22169.1, Microsoft.CodeAnalysis.Common 4.2.0-3.22169.1.
       For full logs, run 'nix log /nix/store/v090z18vxrbnk6l41hjwhgjabmjj6ydl-omnisharp-roslyn-1.38.2.drv'.
┌[a@sabbath] [/dev/pts/3] [1]
└[~/projects/o]>
```
