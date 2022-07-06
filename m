From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 14:46:21 +0000
Message-ID: <170464.rc914931093@nixpkgs.nixlore.dev>
In-Reply-To: <170464.rc914893692@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.rc914893692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r914931093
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

Actually since I have to set `dontNpmInstall = true` now because of Node.js 16, this may not be necessary any longer (since it was to make `npm install` happy with node2nix's generated package-lock.json).
