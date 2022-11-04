From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 3.2.4 -> 4.3.0
Date: Fri, 04 Nov 2022 13:26:47 +0000
Message-ID: <197075.rc1014019754@nixpkgs.nixlore.dev>
In-Reply-To: <197075.rc1013967598@nixpkgs.nixlore.dev>
References: <197075@nixpkgs.nixlore.dev> <197075.rc1013967598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197075#discussion_r1014019754
X-GitHub-Login: ereslibre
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

For some reason, the downloaded file with `fetchurl` has markup:
```
❯ result/bin/fastly

ERROR: the configuration file is invalid: (1, 1): parsing error: keys cannot contain < character.
```
If I try to download the same URL (https://web.archive.org/web/20221104122906/https://developer.fastly.com/api/internal/cli-config) with curl or wget, I get the raw text file without markup.

Diff on top of this PR: https://gist.github.com/ereslibre/74b5abaef9e6b49df65fc4f8d8c51f5e
