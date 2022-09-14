From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 14 Sep 2022 18:56:02 +0000
Message-ID: <189539.rc971187495@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc970247448@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc970247448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r971187495
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = nativeBuildInputs ++ [ nodejs npmConfigHook npmBuildHook npmInstallHook ];
> +  buildInputs = buildInputs ++ [ nodejs ];
> +
> +  strictDeps = true;
> +
> +  nodeVersion = nodejs.version;
> +  nodeVersionMajor = lib.versions.major nodejs.version;

After sitting on this for a bit, my current thoughts on this are that these are implementation details of the hook that we don't want to be configurable, so they should be substitutions.
