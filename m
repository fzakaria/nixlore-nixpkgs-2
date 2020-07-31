From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfssl: 1.3.2 -> 1.4.1
Date: Fri, 31 Jul 2020 05:42:05 +0000
Message-ID: <94123.rc463415444@nixpkgs.nixlore.dev>
In-Reply-To: <94123.rc463408013@nixpkgs.nixlore.dev>
References: <94123@nixpkgs.nixlore.dev> <94123.rc463408013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94123#discussion_r463415444
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
> @@ -1,34 +1,45 @@
> [...]
> +    "cmd/mkbundle"
>    ];
>  
> +  vendorSha256 = null;
> +
> +  preBuild = ''
> +    pushd cli/serve
> +    ${go-rice}/bin/rice embed-go

Done! Thanks for this hands-on tip!
