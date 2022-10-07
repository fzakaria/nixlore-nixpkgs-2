From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry2nix: 1.31.0 -> 1.33.0
Date: Fri, 07 Oct 2022 22:46:46 +0000
Message-ID: <194865.rc990538317@nixpkgs.nixlore.dev>
In-Reply-To: <194865.patch.f439af5ce6d9@nixpkgs.nixlore.dev>
References: <194865@nixpkgs.nixlore.dev> <194865.patch.f439af5ce6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194865#discussion_r990538317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
> @@ -42,18 +42,33 @@ let
> [...]
>  
>                html=$(mktemp -d)
>                sphinx-build -b html -d $doc_cache doc/ $out/share/nixops/doc
> +
> +              # Override buggy nixpkgs function
> +              pythonOutputDistPhase() {
> +                echo "no-op output dist phase"
> +              }

What is wrong with the dist phase? Can we try to fix it, please.
