From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule` with `ReadyToRun` restricts the derivation to a single platform
Date: Tue, 09 May 2023 13:46:50 +0000
Message-ID: <230848.c1540159389@nixpkgs.nixlore.dev>
In-Reply-To: <230848@nixpkgs.nixlore.dev>
References: <230848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230848#issuecomment-1540159389
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sharing your case study.

This issue reports that the platform of `crossgen2` changes depending on the environment in which `fetch-deps` is run, even though we have restored using multiple rids.
For example, [this file](https://github.com/NixOS/nixpkgs/blob/d7bbeedaac9f07965cb47d0e5ec3301fd2a91aaa/pkgs/applications/audio/tone/nuget-deps.nix#LL31C3-L31C157) was generated on `x86_64-linux`, but when generated on `aarch64-darwin`, it is overwritten as follows.
``` diff
- (fetchNuGet { pname = "Microsoft.NETCore.App.Crossgen2.linux-x64"; ...
+ (fetchNuGet { pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64"; ...
```
It means that `deps.nix`, which contains all of linux-x64, linux-arm64, or osx-arm64 cannot be generated.
This issue might be a problem with `nuget-to-nix`.
