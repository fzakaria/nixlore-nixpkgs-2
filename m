From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdigger: init at 1.2.0
Date: Fri, 17 Jun 2022 19:05:59 +0000
Message-ID: <177868.rc900438738@nixpkgs.nixlore.dev>
In-Reply-To: <177868.rc900435442@nixpkgs.nixlore.dev>
References: <177868@nixpkgs.nixlore.dev> <177868.rc900435442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177868#discussion_r900438738
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kdigger/default.nix b/pkgs/tools/security/kdigger/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/quarkslab/kdigger/commands.VERSION=v${version}"
> +  ];
> +
> +  preBuild = ''
> +    ldflags+=" -X github.com/quarkslab/kdigger/commands.GITCOMMIT=$(cat COMMIT)"
> +    ldflags+=" -X github.com/quarkslab/kdigger/commands.BUILDERARCH=$(uname -m)"

How so, shouldn't it always be x86-64 on an x86_64 builder and aarch64 if crosscompiled for x86_64-linux from an aarch64-linux platform?

It doesnt have other details like kernel label/name/whatever, date, etc
