From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sun, 18 Dec 2022 10:49:54 +0000
Message-ID: <197613.rc1051575060@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1051572864@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1051572864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1051575060
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -14,18 +24,58 @@ buildGoModule rec {
> [...]
> +    "-w"
> +    "-X github.com/coder/coder/buildinfo.tag=${version}"
> +  ];
> +
> +  preBuild = ''
> +    export HOME=$TEMPDIR
> +
> +    cd site

Mind blown 😱 . Didn't know that exists 😂
