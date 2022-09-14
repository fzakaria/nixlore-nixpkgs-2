From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 14 Sep 2022 02:25:23 +0000
Message-ID: <189539.rc970247448@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r970247448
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

I wonder if these should be substitutions instead of environment variables, or maybe the Node source should be moved. (These were originally substitutions, but I moved them because I thought the more things that can be shared between different Node versions' of these hooks, the better -- but I do the substitution of the source so that point's moot right now.)

What about `hostNode` in `npmInstallHook`? What makes a good substitution versus an environment variable? I think it's just a matter of what... feels right? I don't know!

Also: maybe I should do the version splitting in Bash? Not sure, it's probably not worth it, especially if I move to substitutions.
