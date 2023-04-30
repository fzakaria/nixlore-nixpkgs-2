From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 1.21.0 -> 1.30.0
Date: Sun, 30 Apr 2023 18:51:49 +0000
Message-ID: <220687.rc1181277570@nixpkgs.nixlore.dev>
In-Reply-To: <220687.rc1179480349@nixpkgs.nixlore.dev>
References: <220687@nixpkgs.nixlore.dev> <220687.rc1179480349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220687#discussion_r1181277570
X-GitHub-Login: spacefrogg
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

Thanks! I don't know how I could miss that... Now, that I'm using it right, it's even simpler than before.
