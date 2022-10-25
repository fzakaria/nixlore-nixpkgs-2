From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Tue, 25 Oct 2022 04:34:44 +0000
Message-ID: <185756.rc1003987784@nixpkgs.nixlore.dev>
In-Reply-To: <185756.rc1003977320@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev> <185756.rc1003977320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#discussion_r1003987784
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/wrap/default.nix b/pkgs/tools/text/wrap/default.nix
> @@ -13,6 +13,8 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> +  # package still builds but the vendor isn't reproducible with go > 1.17: nix-build -A $name.go-modules --check
> +  # may end up needing to mark the package as broken

Technically the package is broken as the vendor isn't reproducible with go > 1.17 but I'm not marking it as broken because the vendor is still cached. 

To fix it upstream needs to update their go.{mod,sum} for go > 1.17 and then that change needs to be applied here.

So for now it's fine but it may become a problem at some point and then we'll either need to apply an upstream fix or mark it as broken.
