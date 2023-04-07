From: "stefan-bordei" <stefan-bordei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2:init at 1.26.3+rke2r1
Date: Fri, 07 Apr 2023 07:11:06 +0000
Message-ID: <224120.rc1160492001@nixpkgs.nixlore.dev>
In-Reply-To: <224120.rc1160351461@nixpkgs.nixlore.dev>
References: <224120@nixpkgs.nixlore.dev> <224120.rc1160351461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224120#discussion_r1160492001
X-GitHub-Login: stefan-bordei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-MC3INsuXV2JmazdXOAAslFlApvql6uOnOkWV8u0diOw=";
> +  };
> +
> +  vendorHash = "sha256-W9Phc1JYa3APAKvI34RWqMy4xfmwgX3BaOh4bQYFEnU=";
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [ "-s" "-w" "-X=main.VERSION=v${version}" ];

Hi @lilyinstarlight  
Thank you so much for spotting this! I used the `rke` package as a guide and completely missed the fact that `rke2` does not have/need to use a `-X` flag to update the `VERSION` var in `main.go` so I completely removed it, ran tests locally, built locally and tested basic functionality and it all looks good on my side.

Please let me know if you want me to make any changes and I will update my PR.
I will resolve this conversation but if you don't like my resolution please feel free to re-open it and I can test with the suggested change you made above.

Thank you!
