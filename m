From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 01:39:39 +0000
Message-ID: <244152.rc1267443823@nixpkgs.nixlore.dev>
In-Reply-To: <244152.r1536119997@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.r1536119997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267443823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-app/default.nix b/pkgs/build-support/make-darwin-app/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      ln -s $binDir/${binaryName} $out/bin
> +    fi
> +    '';
> +
> +    meta = {
> +      platforms = lib.platforms.darwin;
> +      mainProgram = binaryName;
> +      name = pname;

Needs `meta.sourceProvenance`, since this isn't built from source.
