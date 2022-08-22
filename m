From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Mon, 22 Aug 2022 20:23:13 +0000
Message-ID: <187359.c1222939682@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1222939682
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that ive regenerated the dependencies for archisteamfarm to merge the existing nuget lockfiles it used. Otherwise the update script couldnt be properly migrated. I did test the build for both aarch64 and and x86 linux, worked fine. I do recall the package had some weird issue with not generating all nuget deps when setting the `--runtime` flag, but whatever it was its fixed now.

Now that the maintainers of that package are pinged anyway: I noticed it has disabled automated updates:
https://github.com/NixOS/nixpkgs/blob/858712163c522174181456edb008f3496b0a0561/pkgs/applications/misc/ArchiSteamFarm/default.nix#L14
 Is that because cross compilation used to be required for regenerating the dependency lockfile? And can we enable it again now?
