From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: use node 18
Date: Wed, 24 May 2023 18:45:45 +0000
Message-ID: <233092.rc1204625474@nixpkgs.nixlore.dev>
In-Reply-To: <233092.rc1199780639@nixpkgs.nixlore.dev>
References: <233092@nixpkgs.nixlore.dev> <233092.rc1199780639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233092#discussion_r1204625474
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/default.nix b/pkgs/applications/video/mirakurun/default.nix
> @@ -1,96 +1,71 @@
> [...]
> +        isMusl = if stdenv.hostPlatform.isMusl then "true" else "false";
> +      };
>      in
>      ''
> -      mkdir -p $out/bin
> +      mkdir -p $out/share/man/man1
> +      sed 's/@DESCRIPTION@/${meta.description}/g' ${./mirakurun.1} \
> +        | ${gzip}/bin/gzip > $out/share/man/man1/mirakurun.1.gz

Thanks, I pushed a fix.
