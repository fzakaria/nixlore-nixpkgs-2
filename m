From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sun, 06 Feb 2022 10:06:39 +0000
Message-ID: <158098.rc800156430@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800105906@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800105906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800156430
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

I though that if we could avoid `rec`, we should do it.

Anyway, I'll follow your advice and update my changes to reflect this.
