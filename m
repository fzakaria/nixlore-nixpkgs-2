From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Ensure certs are always protected
Date: Sun, 16 May 2021 17:17:37 +0000
Message-ID: <121750.rc633115237@nixpkgs.nixlore.dev>
In-Reply-To: <121750.patch.083aba4f83b1@nixpkgs.nixlore.dev>
References: <121750@nixpkgs.nixlore.dev> <121750.patch.083aba4f83b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121750#discussion_r633115237
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -357,6 +357,10 @@ let
>            ln -sf fullchain.pem out/cert.pem
>            cat out/key.pem out/fullchain.pem > out/full.pem
>          fi
> +
> +        # By default group will have no access to the cert files.
> +        # This chmod will fix that.
> +        chmod 640 out/*

We require world readability of http-01 challenges, so no UMask change here.
