From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-linter: 0.3.0 -> 0.4.0
Date: Wed, 06 Jul 2022 19:09:53 +0000
Message-ID: <180371.rc915170734@nixpkgs.nixlore.dev>
In-Reply-To: <180371.patch.fbdffd67ff40@nixpkgs.nixlore.dev>
References: <180371@nixpkgs.nixlore.dev> <180371.patch.fbdffd67ff40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180371#discussion_r915170734
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-linter/default.nix b/pkgs/development/tools/kube-linter/default.nix
> @@ -1,22 +1,31 @@
> [...]
> -    sha256 = "ZqnD9zsh+r1RL34o1nAkvO1saKe721ZJ2+DgBjmsH58=";
> +    sha256 = "XAsPbl9fqYk2nhDxRg5wyPwciwSpfigoBZ4hzdWAVgw=";
>    };
>  
> -  vendorSha256 = "sha256-tm1+2jsktNrw8S7peJz7w8k3+JwAYUgKfKWuQ8zIfvk=";
> +  vendorSha256 = "sha256-0bjAIHSjw0kHrh9CzJHv1UAaBJDn6381055eOHufvCw=";
> +
> +  nativeBuildInputs = [ installShellFiles ];

nativeBuildInputs is `buildPhase`, it should be after `ldflags` which is `configurePhase`.

Phases go like this: unpack/fetch => patch => configure => build => check => install => ...
