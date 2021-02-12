From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.4.2 -> 1.4.4
Date: Fri, 12 Feb 2021 05:48:36 +0000
Message-ID: <112833.rc575002351@nixpkgs.nixlore.dev>
In-Reply-To: <112833.rc574912183@nixpkgs.nixlore.dev>
References: <112833@nixpkgs.nixlore.dev> <112833.rc574912183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112833#discussion_r575002351
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -2,21 +2,21 @@
>  
>  buildGoModule rec {
>    pname = "tailscale";
> -  version = "1.4.2";
> -  tagHash = "f40ccb086c4c3f09b3cc67b7c559bd2c5d3cf953"; # from `git rev-parse v1.4.2`
> +  version = "1.4.4";
> +  tagHash = "f40ccb086c4c3f09b3cc67b7c559bd2c5d3cf953"; # from `git rev-parse v1.4.4`

Okay, the code treats the commit hash as optional. In that case, we can remove `tagHash` completely, and remove ` -X tailscale.com/version.GitCommit=${tagHash}` from the preBuild command. Then this derivation will be completely automatically updatable for future changes. WDYT?
