From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: init at 0.3.3
Date: Tue, 19 Apr 2022 16:18:39 +0000
Message-ID: <169312.rc853259662@nixpkgs.nixlore.dev>
In-Reply-To: <169312.rc853237346@nixpkgs.nixlore.dev>
References: <169312@nixpkgs.nixlore.dev> <169312.rc853237346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169312#discussion_r853259662
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "-X sigs.k8s.io/release-utils/version.gitVersion=v${version}"
> +    "-X sigs.k8s.io/release-utils/version.gitTreeState=clean"
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)"
> +    ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"

> I think it would also be alright to fill out the date with unix epoch 0, all the other software in nixpkgs does this.

It would be fine but I'd prefer to fill out `SOURCE_DATE_EPOCH` correctly, especially for programs in the supply-chain security and reproducibility space

IIRC `src.rev` will just give `v${version}` rather than the commit sha now. although that might just be if you dont have leaveDotGit or something else that forces fetching with git

*Edit:*

```
nix-repl> legacyPackages.x86_64-linux.apko.src.rev
"v0.3.3"
```
