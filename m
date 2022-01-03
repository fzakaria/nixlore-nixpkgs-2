From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner update to 2.286.0 with dotnet sdk 6.0
Date: Mon, 03 Jan 2022 16:02:50 +0000
Message-ID: <152387.c1004190453@nixpkgs.nixlore.dev>
In-Reply-To: <152387@nixpkgs.nixlore.dev>
References: <152387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152387#issuecomment-1004190453
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on a quick look at this derivation, the only functionality missing from `buildDotnetModule` would be building unit tests seperately from the main package, with different flags: https://github.com/NixOS/nixpkgs/blob/8b138c90318712d0a0c19732a32a4d1394f5168f/pkgs/development/tools/continuous-integration/github-runner/default.nix#L198

Currently it's compiled together with the installed package, with shared flags. I'll look into implementing that functionality, in the meantime I think we can merge this.

 I'm not sure we should build unit tests in the `checkPhase` btw, shouldn't that be done in `buildPhase`?

> Using that would allow you to get rid of `runtimeIds`, `nugetSource`, `createDepsFile`, etc.

Also, runtime IDs are not yet supported by `buildDotnetModule`. Though the implementation used now could just be copied over.
