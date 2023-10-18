From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 18 Oct 2023 00:15:15 +0000
Message-ID: <256230.rc1362949109@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362050535@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362050535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362949109
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  sed -ie '
> +    /^entrypoint()$/ {
> +      x ;
> +      r ${confPath}
> +      }' main.py
> +
> +  echo "entrypoint()" >> main.py

This whole thing feels way more complicated than it needs to be... why not just use [makeWrapper](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) with environment variables?
