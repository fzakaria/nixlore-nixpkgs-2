From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sat, 05 Feb 2022 23:27:57 +0000
Message-ID: <158098.rc800108294@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800105906@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800105906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800108294
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
> @@ -1,10 +1,17 @@
> [...]
> -buildPecl {
> +{ buildPecl, lib, rabbitmq-c, fetchFromGitHub }:
> +let
>    pname = "amqp";
> +  version = "1.11.0";
> +in
> +buildPecl {
> +  inherit pname version;

I'm not yet used to `rec`. Is there an issue doing what I did or `rec` is just another syntax for the same thing?
