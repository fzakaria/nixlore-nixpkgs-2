From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: 1.11.2 -> 1.13.0
Date: Thu, 21 Sep 2023 22:32:12 +0000
Message-ID: <256577.rc1333661375@nixpkgs.nixlore.dev>
In-Reply-To: <256577.rc1333646409@nixpkgs.nixlore.dev>
References: <256577@nixpkgs.nixlore.dev> <256577.rc1333646409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256577#discussion_r1333661375
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -1,39 +1,52 @@
> [...]
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  # Trusted by this computer: no: x509: “cert-manager” certificate is not trusted
> +  doCheck = false;

Indeed, the tests only fail on darwin. Adding `cacert` or enabling `__darwinAllowLocalNetworking = true;` doesn't help either, so I give up.
