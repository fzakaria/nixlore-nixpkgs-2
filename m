From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: 0.14 -> 0.15, add update-script
Date: Fri, 15 Oct 2021 08:04:14 +0000
Message-ID: <140702.rc729607889@nixpkgs.nixlore.dev>
In-Reply-To: <140702.rc727512790@nixpkgs.nixlore.dev>
References: <140702@nixpkgs.nixlore.dev> <140702.rc727512790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140702#discussion_r729607889
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -1,20 +1,26 @@
> [...]
>    doCheck = false;
>  
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };
> +

I'm not sure what you mean when you write "**just** use nix-update" ― I don't see any other packages using `nix-update` in `passthru.updateScript`. 

Are you suggesting that this package should not be automatically updated by bots like r-ryantm?
I do not want to be manually raising PRs for each new version.
