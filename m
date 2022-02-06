From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sun, 06 Feb 2022 00:32:25 +0000
Message-ID: <158098.rc800110762@nixpkgs.nixlore.dev>
In-Reply-To: <158098.rc800105906@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.rc800105906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800110762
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

Recursive attrsets allow you to refer to other attributes in the set. It is mostly the same, only slightly more concise:

```suggestion
buildPecl rec {
  pname = "amqp";
  version = "1.11.0";
```
