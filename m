From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: enable tests
Date: Wed, 06 Apr 2022 18:59:42 +0000
Message-ID: <167403.rc844292963@nixpkgs.nixlore.dev>
In-Reply-To: <167403.patch.dc423523ad79@nixpkgs.nixlore.dev>
References: <167403@nixpkgs.nixlore.dev> <167403.patch.dc423523ad79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167403#discussion_r844292963
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -13,6 +13,11 @@ buildGoModule rec {
>  
>    vendorSha256 = null;
>  
> +  postPatch = ''

I'd typically put this in a `preCheck` but it doesn't really matter

Also it'd be good if you add a comment explaining why this test should be skipped (I'd guess networking)
