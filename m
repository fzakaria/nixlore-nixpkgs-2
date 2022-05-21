From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FFXIVLauncher
Date: Sat, 21 May 2022 23:57:40 +0000
Message-ID: <172750.c1133785690@nixpkgs.nixlore.dev>
In-Reply-To: <172750@nixpkgs.nixlore.dev>
References: <172750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172750#issuecomment-1133785690
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To generate xivdeps.nix you can download the source code of XIVLauncher, go into src/XIVLauncher.Core/ and run dotnet restore -r linux-x64 XIVLauncher.Core.csproj --packages ./nuget_tmp.packages, followed by nuget-to-nix ./nuget_tmp.packages > xivdeps.nix. You can get both dependencies with nix shell nixpkgs#dotnet-sdk nixpkgs#nuget-to-nix.

Just FYI, a passthru script to generate the `xivdeps.nix` lockfile is actually provided by `buildDotnetModule`, you can build it with `nix build nixpkgs#xivlauncher.fetch-deps`. Running the `result` script that generates should push the generated lockfile to `/tmp`.
