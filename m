From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 17 Oct 2023 12:41:36 +0000
Message-ID: <256230.rc1362050535@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.7d667a0996d7@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.7d667a0996d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362050535
X-GitHub-Login: SomeoneSerge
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

Fairly ugly, but I didn't want any environment variables/runtime stuff, just a static "resource" included in the ~~binary~~ script. If you suggest a cleaner way I'll happily rewrite this
