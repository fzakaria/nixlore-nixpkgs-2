From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: specify go OS and arch explicitly
Date: Thu, 28 Jul 2022 11:52:42 +0000
Message-ID: <182979.rc932121495@nixpkgs.nixlore.dev>
In-Reply-To: <182979.rc932119383@nixpkgs.nixlore.dev>
References: <182979@nixpkgs.nixlore.dev> <182979.rc932119383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182979#discussion_r932121495
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -37,7 +37,8 @@ buildGoModule rec {
>    ];
>    preBuild = ''
>      ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
> -    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"
> +    ldflags+=" -X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOHOSTOS}"
> +    ldflags+=" -X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOHOSTARCH}"
>    '';

good point
