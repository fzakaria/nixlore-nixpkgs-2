From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Tue, 27 Dec 2022 18:26:57 +0000
Message-ID: <207605.rc1057840330@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.0dcce69be6bc@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.0dcce69be6bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1057840330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
> @@ -1,15 +1,28 @@
> [...]
>  
>    buildInputs = [ rabbitmq-c ];
>  
>    AMQP_DIR = rabbitmq-c;
>  
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "php.extensions.amqp";

This should no longer be necessary https://github.com/NixOS/nixpkgs/pull/207744
