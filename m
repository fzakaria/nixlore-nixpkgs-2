From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 3.2.4 -> 4.3.0
Date: Fri, 04 Nov 2022 12:29:22 +0000
Message-ID: <197075.rc1013967598@nixpkgs.nixlore.dev>
In-Reply-To: <197075.patch.6a20958e75b1@nixpkgs.nixlore.dev>
References: <197075@nixpkgs.nixlore.dev> <197075.patch.6a20958e75b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197075#discussion_r1013967598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -37,7 +37,107 @@ buildGoModule rec {
>      "-X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOHOSTOS}"
>      "-X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOHOSTARCH}"
>    ];
> -  preBuild = ''
> +  preBuild = let
> +    # This file is retrieved from
> +    # https://developer.fastly.com/api/internal/cli-config. In order

Please fetch https://web.archive.org/web/20221104122906/https://developer.fastly.com/api/internal/cli-config instead of vendoring this.
