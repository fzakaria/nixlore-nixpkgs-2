From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 1.21.0 -> 1.30.0
Date: Sat, 29 Apr 2023 20:31:50 +0000
Message-ID: <220687.rc1181124877@nixpkgs.nixlore.dev>
In-Reply-To: <220687.rc1179480349@nixpkgs.nixlore.dev>
References: <220687@nixpkgs.nixlore.dev> <220687.rc1179480349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220687#discussion_r1181124877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/default.nix b/pkgs/development/tools/build-managers/goredo/default.nix
> @@ -22,12 +22,15 @@ buildGoModule rec {
> [...]
> +  inherit (sharness) SHARNESS_TEST_SRCDIR;
>  
>    vendorSha256 = null;
>    subPackages = [ "." ];
>  
> -  preBuild = "cd src";
> +  preBuild = ''
> +    export GOPATH=$TMPDIR/go/bin

It is set here https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L107
