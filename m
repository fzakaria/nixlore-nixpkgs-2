From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: remove unused fetchpatch
Date: Sun, 11 Dec 2022 19:51:34 +0000
Message-ID: <205662.rc1045287667@nixpkgs.nixlore.dev>
In-Reply-To: <205662.patch.9d32b64dee77@nixpkgs.nixlore.dev>
References: <205662@nixpkgs.nixlore.dev> <205662.patch.9d32b64dee77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205662#discussion_r1045287667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -13,7 +13,7 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-iTaZ5/0UrLJ3JE3FwQpvjKKrhqklG4n1WFTJhWfj/rI=";
>  
> -  ldflags = [ "-X github.com/robinovitch61/wander/cmd.Version=v${version}" ];
> +  ldflags = [ "-X" "github.com/robinovitch61/wander/cmd.Version=v${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X" "github.com/robinovitch61/wander/cmd.Version=v${version}" ];
```
