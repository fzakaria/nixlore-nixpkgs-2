From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: use buildGoModule
Date: Sat, 25 Jun 2022 01:47:00 +0000
Message-ID: <176200.rc906618263@nixpkgs.nixlore.dev>
In-Reply-To: <176200.rc906446057@nixpkgs.nixlore.dev>
References: <176200@nixpkgs.nixlore.dev> <176200.rc906446057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176200#discussion_r906618263
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -1,23 +1,46 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/git-town/git-town/src/cmd.version=v${version}"
> +    "-X github.com/git-town/git-town/src/cmd.buildDate=nix"
> +  ];
> +
> +  checkInputs = [ git ];
> +  preCheck =

Right now, `checkFlags` is not working. See https://github.com/NixOS/nixpkgs/pull/173702.
