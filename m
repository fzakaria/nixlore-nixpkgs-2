From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Tue, 17 Jan 2023 19:16:16 +0000
Message-ID: <204521.c1385925701@nixpkgs.nixlore.dev>
In-Reply-To: <204521@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#issuecomment-1385925701
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've been busy during the holidays. I switched to using `buildNpmPackage`  with the patch supplied by @winterqt (thanks again for that). Based on that I did the version upgrade.

There is one flaw with [3a849a8](https://github.com/NixOS/nixpkgs/pull/204521/commits/3a849a8c06d616d96e29c67b956603dacecb3d35) though, I wasn't able to run `pkgs/development/node-packages/generate.sh` with the new tree since it keeps failing with
```
fetching local directory: ../quicktype-core from quicktype/quicktype-graphql-input
Error: ENOENT: no such file or directory, open '/home/username/projects/nixpkgs/pkgs/development/node-packages/quicktype/quicktype-core/package.json
```
I'm going to create an issue for that.

The question remain wether we should wait for the issue to be resolved so that I can fixup [3a849a8](https://github.com/NixOS/nixpkgs/pull/204521/commits/3a849a8c06d616d96e29c67b956603dacecb3d35) by running `generate.sh`  and getting rid of everything related to photoprism or simply use it as is and wait for some other PR to run `generate.sh`?

I'm actually tired of leaving my pc on over night to run this `generate.sh`just to see that it failed half way :(
