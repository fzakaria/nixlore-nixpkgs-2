From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 14:54:58 +0000
Message-ID: <170464.rc914941574@nixpkgs.nixlore.dev>
In-Reply-To: <170464.rc914893692@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.rc914893692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r914941574
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  dontNpmInstall = true;
> +
> +  preRebuild = ''
> +    # remove electron dependencies from package.json
> +    mv package.json package.orig.json
> +    grep -v '"electron"\|"electron-installer-debian"\|"electron-packager"\|"electron-packager-plugin-non-proprietary-codecs-ffmpeg"' package.orig.json >package.json

Yep we don't have to do this `package.json` shuffle any longer since `dontNpmInstall = true` is set, so I've removed these lines
