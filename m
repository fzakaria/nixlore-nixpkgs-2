From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: fix build by splitting off nodejs part
Date: Wed, 12 Jul 2023 12:01:39 +0000
Message-ID: <243052.rc1261074918@nixpkgs.nixlore.dev>
In-Reply-To: <243052.rc1261034770@nixpkgs.nixlore.dev>
References: <243052@nixpkgs.nixlore.dev> <243052.rc1261034770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243052#discussion_r1261074918
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailpit/default.nix b/pkgs/servers/mail/mailpit/default.nix
> @@ -19,23 +20,45 @@ buildGoModule rec {
> [...]
> +    };
>  
> -  npmDeps = fetchNpmDeps {
> -    inherit src;
> -    hash = "sha256-6VCs8125fTJkZW+eZgK56j7ccK8tcGhIXiq2HkYp4XM=";
> +    nativeBuildInputs = [ nodejs python3 libtool npmHooks.npmConfigHook ];
> +
> +    buildPhase = ''

There's not much use in this case, I think? The `ui` derivation is not accessible, I believe, so there's also no opportunity to manipulate it with `overrideAttrs` or so.
