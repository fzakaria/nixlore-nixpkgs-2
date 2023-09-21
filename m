From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: 1.11.2 -> 1.13.0
Date: Thu, 21 Sep 2023 22:16:57 +0000
Message-ID: <256577.rc1333652442@nixpkgs.nixlore.dev>
In-Reply-To: <256577.rc1333646409@nixpkgs.nixlore.dev>
References: <256577@nixpkgs.nixlore.dev> <256577.rc1333646409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256577#discussion_r1333652442
X-GitHub-Login: JoshVanL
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

FWIW, it built fine on my machine removing these lines (and running the checks).
