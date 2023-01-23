From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] operator-sdk: build all binaries
Date: Mon, 23 Jan 2023 07:26:03 +0000
Message-ID: <201773.rc1083714507@nixpkgs.nixlore.dev>
In-Reply-To: <201773.patch.6f51b1834ab5@nixpkgs.nixlore.dev>
References: <201773@nixpkgs.nixlore.dev> <201773.patch.6f51b1834ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201773#discussion_r1083714507
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -29,9 +29,14 @@ buildGoModule rec {
> [...]
> +    "cmd/ansible-operator"
> +    "cmd/helm-operator"
>      "cmd/operator-sdk"
>    ];
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ go ];
> +

Looks like these lines are redundant? (And causing eval failures)
