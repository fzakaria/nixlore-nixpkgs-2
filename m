From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sat, 05 Feb 2022 22:33:38 +0000
Message-ID: <158098.rc800105906@nixpkgs.nixlore.dev>
In-Reply-To: <158098.patch.b649d29c6e5a@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.patch.b649d29c6e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800105906
X-GitHub-Login: jtojnar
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

Why not just use `rec`?
