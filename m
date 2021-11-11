From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Thu, 11 Nov 2021 19:53:22 +0000
Message-ID: <142468.c966581396@nixpkgs.nixlore.dev>
In-Reply-To: <142468@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#issuecomment-966581396
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avdv I'm sorry it's such a pain to update the dependencies for msbuild.  You basically need to unpack, patch and build, but without the local nuget sources, then run create-deps.sh.

I threw together something quick that should work as an example:

https://github.com/corngood/nixpkgs/commit/msbuild-deps

```
nix-shell -A msbuild --run createDeps
```
should create `./deps.nix`

So much of the build process is required that I'm not sure how best to split this between the derivation and the shell script.  Any ideas?
