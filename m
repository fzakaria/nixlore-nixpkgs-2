From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: 1.85 -> 2.05
Date: Thu, 30 Jun 2022 11:55:23 +0000
Message-ID: <178581.rc910933578@nixpkgs.nixlore.dev>
In-Reply-To: <178581.patch.bd4ffe92d170@nixpkgs.nixlore.dev>
References: <178581@nixpkgs.nixlore.dev> <178581.patch.bd4ffe92d170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178581#discussion_r910933578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -1,35 +1,35 @@
> [...]
>  
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  postInstall = ''
> +    for f in lesspipe.sh lesscomplete; do
> +      wrapProgram "$out/bin/$f" --prefix-each PATH : "${lib.makeBinPath [ file gnused procps ]}"
> +    done
> +  '';

Hardcoding the binaries is probably better than wrapping.
