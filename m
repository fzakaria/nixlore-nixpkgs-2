From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Thu, 29 Dec 2022 02:19:16 +0000
Message-ID: <206477.rc1058692803@nixpkgs.nixlore.dev>
In-Reply-To: <206477.r1232132027@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.r1232132027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1058692803
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/npm.patch b/pkgs/build-support/node/build-npm-package/npm.patch
> @@ -0,0 +1,83 @@
> [...]
> ++      const patchShebangs = () => spawn("@bash@", ["-c", "source @stdenv@/setup; patchShebangs node_modules"], { cwd: dir });
> ++
> +       // the DirFetcher will do its own preparation to run the prepare scripts
> +       // All we have to do is put the deps in place so that it can succeed.
> +       return npm(
> +         this.npmBin,
> +-        [].concat(this.npmInstallCmd).concat(this.npmCliConfig),
> ++        ["ci", "--ignore-scripts"],

Maybe add a comment for why this ignores `this.npmCliConfig`, and add in `npmFlags` and `npmInstallFlags` so that they get propogated for all recursive `npm` calls
