From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Thu, 29 Dec 2022 02:19:34 +0000
Message-ID: <206477.rc1058692884@nixpkgs.nixlore.dev>
In-Reply-To: <206477.r1232132027@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.r1232132027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1058692884
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/npm.patch b/pkgs/build-support/node/build-npm-package/npm.patch
> @@ -0,0 +1,83 @@
> [...]
> +         { ...process.env, _PACOTE_NO_PREPARE_: noPrepare.join('\n') },
> +-        { message: 'git dep preparation failed' }
> ++        { message: 'git dep preparation failed (ci)' }
> +       )
> ++      .then(patchShebangs)
> ++      .then(() => npm(
> ++        this.npmBin,
> ++        ["rebuild"],

Same as above but with `npmFlags` and `npmRebuildFlags`
