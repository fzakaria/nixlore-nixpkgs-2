From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Fri, 30 Dec 2022 16:48:40 +0000
Message-ID: <205561.rc1059460911@nixpkgs.nixlore.dev>
In-Reply-To: <205561.rc1056851426@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev> <205561.rc1056851426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#discussion_r1059460911
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -391,6 +391,38 @@ let
>    );
>  
>    mkCertOwnershipAssertion = import ../../../security/acme/mk-cert-ownership-assertion.nix;
> +
> +  snakeOilCert = pkgs.runCommand "nginx-config-validate-cert" { nativeBuildInputs = [ pkgs.openssl.bin ]; } ''

this certificate is only used during build, so reusing it or sharing it via a binary cache is not a problem
