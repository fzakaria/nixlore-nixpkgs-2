From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 14:38:15 +0000
Message-ID: <170464.rc914921618@nixpkgs.nixlore.dev>
In-Reply-To: <170464.rc914893632@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.rc914893632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r914921618
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    # remove electron dependencies from package.json
> +    mv package.json package.orig.json
> +    grep -v '"electron"\|"electron-installer-debian"\|"electron-packager"\|"electron-packager-plugin-non-proprietary-codecs-ffmpeg"' package.orig.json >package.json
> +  '';
> +
> +  postInstall = ''
> +    # fix shebangs in node_modules
> +    patchShebangs --build $out/lib/node_modules/open-stage-control/node_modules/

Unfortunately with the way node2nix generates the derivations, the files don't exist until `installPhase` (see [here](https://github.com/NixOS/nixpkgs/blob/da4602bf6bc710817ba4a8a1465a4ed6c79805b6/pkgs/development/node-packages/node-env.nix#L436)). There is a `preRebuild` hook right after the directory tree is set up with dependencies (see [here](https://github.com/NixOS/nixpkgs/blob/da4602bf6bc710817ba4a8a1465a4ed6c79805b6/pkgs/development/node-packages/node-env.nix#L359)), but `unpackPhase` is default a no-op (see [here](https://github.com/NixOS/nixpkgs/blob/da4602bf6bc710817ba4a8a1465a4ed6c79805b6/pkgs/development/node-packages/node-env.nix#L492-L493))

It looks like I don't need to be running `patchShebangs` anymore though so I'm going to remove this part
