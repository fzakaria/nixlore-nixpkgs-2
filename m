From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 5.0.0 -> 5.2.0
Date: Mon, 28 Aug 2023 21:15:03 +0000
Message-ID: <249148.c1696421438@nixpkgs.nixlore.dev>
In-Reply-To: <249148@nixpkgs.nixlore.dev>
References: <249148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249148#issuecomment-1696421438
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'm sorry but I couldn't figure out how to do this, and I could not find any relevant examples of other pnpm-based projects that were moved out of `nodePackages`. All packages I saw used `buildNpmPackage` + `fetchFromGitHub` but that's not currently possible for Prisma because the necessary tooling to reproducibly build it from source in nixpkgs doesn't exist yet.

I tried using `buildNpmPackage` by fetching the released tarball from the npm registry as `src` and setting `dontNpmBuild = true`. The idea was to to provide a fake `package-lock.json` file that only contained the single runtime dependency of the `prisma` package and copy it in `postPatch`, but that didn't work as I still got `ENOTCACHED` errors from npm for the devDependencies, even with `﻿﻿﻿npmInstallFlags = [ "--omit" "dev" ]`. It would also add more maintenance cost even if it worked since that custom lockfile would need to be updated somehow (either manually or with some script).

I'd suggest we keep it as is for now. If you have any ideas or suggestions about how to approach this, I'm happy to try that in a separate PR.
