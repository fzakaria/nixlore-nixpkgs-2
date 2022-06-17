From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdigger: init at 1.2.0
Date: Fri, 17 Jun 2022 23:03:45 +0000
Message-ID: <177868.rc900547254@nixpkgs.nixlore.dev>
In-Reply-To: <177868.rc900435442@nixpkgs.nixlore.dev>
References: <177868@nixpkgs.nixlore.dev> <177868.rc900435442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177868#discussion_r900547254
X-GitHub-Login: SuperSandro2000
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

Yeah, you're right. I thought it includes the x86_64 variants but we still shouldn't use it because it depends on the build machine and not the nixpkgs platform. Also it probably breaks easily on binfmt.
