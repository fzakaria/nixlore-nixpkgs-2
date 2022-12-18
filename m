From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sun, 18 Dec 2022 10:48:06 +0000
Message-ID: <197613.rc1051574826@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1051572864@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1051572864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1051574826
X-GitHub-Login: urandom2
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

no, sorry should have given a suggestion; something like this:
```suggestion
    pushd site
    
    # do stuff
    
    popd
```
