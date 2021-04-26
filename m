From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Mon, 26 Apr 2021 00:47:31 +0000
Message-ID: <120049.rc619910250@nixpkgs.nixlore.dev>
In-Reply-To: <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.patch.2bab1bfc5ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r619910250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,67 @@
> [...]
> +      "-X ${package_url}.version=${version}"
> +      "-X ${package_url}.buildDate=unknown"
> +      "-X ${package_url}.gitCommit=${commit}"
> +      "-X ${package_url}.gitTag=${tag}"
> +      "-X ${package_url}.gitTreeState=clean"
> +    ];
> +
> +  doCheck = false; # If enabled errors as: https://gist.github.com/superherointj/fe06eeba58ed19b5569cef495b18697c

Can we try adding helm, kustomize to checkInputs?
