From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Tue, 12 Sep 2023 23:00:40 +0000
Message-ID: <215137.rc1323691893@nixpkgs.nixlore.dev>
In-Reply-To: <215137.rc1323500544@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.rc1323500544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1323691893
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +let
> +
> +pname = "der-ascii";
> +version = "0.1.0";
> +
> +in

It is considered an "anti-pattern", but we don't have anything prohibiting from using it in Nixpkgs as far as I'm aware and since for `buildGoModule` it's the simplest solution to reuse variables. With `mkDerivation` you can do something like [this](https://github.com/NixOS/nixpkgs/blob/a89cfec0f18d84a4d5488e7bba4616ffe3dcbaf0/pkgs/development/libraries/msgpack-c/default.nix#L9).
