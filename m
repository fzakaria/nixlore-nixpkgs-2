From: "hv15" <hv15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 14:05:20 +0000
Message-ID: <207183.rc1058972043@nixpkgs.nixlore.dev>
In-Reply-To: <207183@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#discussion_r1058972043
X-GitHub-Login: hv15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sac2c/sac2c-unwrapped.nix b/pkgs/development/compilers/sac2c/sac2c-unwrapped.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  patches = [
> +    ./sac2crc.patch
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace cmake/check-repo-version.cmake \
> +      --replace "\''${GIT_COMMAND} describe --tags --abbrev=4 --dirty" "echo ${version}"

Pushing a programmatic solution upstream would be cool. We do assume that any build happens from a git repo, such that we can derive a _version_ from the history, this however limits doing src.tar. builds. Maybe we could introduce a mechanism for provide a source release?
