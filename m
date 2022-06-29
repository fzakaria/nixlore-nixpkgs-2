From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 19:02:53 +0000
Message-ID: <179467.rc910305488@nixpkgs.nixlore.dev>
In-Reply-To: <179467.rc910232370@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.rc910232370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r910305488
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/fastly/cli/pkg/revision.AppVersion=v${version}"
> +    "-X github.com/fastly/cli/pkg/revision.Environment=release"
> +  ];
> +  preBuild = ''
> +    ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
> +    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"

Yup, thanks @bdd!
